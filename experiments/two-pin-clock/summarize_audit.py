#!/usr/bin/env python3
"""Validate every raw two-pin routed clock report and emit a hash-bound summary."""
from pathlib import Path
from collections import Counter
import argparse
import re
from clock_common import ROOT, CORNERS, require, sha, load, save, clock_inventory, slack_values
import sys
sys.path.insert(0,str(ROOT/'tools'))
from design_contract import load_contract
import clock_config_binding
from clock_config_binding import validate_recorded_run_binding


def summarize(out, write=True, path_resolver=None):
    """Validate raw audit evidence; write=False is a read-only package/auditor API.

    path_resolver maps recorded /work, /pdk and /nix paths to the current host.
    The returned summary retains original paths and is identical on either host.
    """
    resolve=lambda value: Path(path_resolver(value) if path_resolver else value)
    out=Path(out).resolve();run=load(out/'audit-input.json')
    require(run['schema_version']==2 and run.get('replay_completed') and run.get('inputs_unchanged'),'Replay is incomplete')
    before=load(out/'input-hashes.json');after=load(out/'input-hashes-after.json')
    require(before==after and before,'Input hashes differ or are absent')
    for path,digest in before.items(): require(sha(resolve(path))==digest,'Bound audit input changed: '+path)
    stage=resolve(run['stage']).resolve()
    require(stage.is_relative_to((ROOT/'physical/runs').resolve()),'STA stage must belong to this checkout')
    for name in ('config.json','state_in.json','state_out.json'):
        recorded=str(Path(run['stage'])/name)
        require(before.get(recorded)==sha(stage/name),'Exact native STA input absent from input hashes: '+recorded)
    helper=Path(clock_config_binding.__file__).resolve()
    require(any(resolve(path).resolve()==helper and digest==sha(helper) for path,digest in before.items()),
            'Run-config binding helper source is not bound')
    require(run['source_state']==load(resolve(run['stage'])/'state_in.json'),'Recorded source state differs from the bound STA stage')
    require(sha(resolve(run['stage'])/'config.json')==run['source_config_sha256'],'Recorded STA config hash differs')
    for path in (run['contract']['path'],run['ownership']['path'],run['source_state']['nl'],run['source_state']['odb'],run['source_state']['sdc'],*run['source_state']['spef'].values()):
        require(path in before,'Required exact input absent from input hashes: '+path)
    contract=load_contract(resolve(run['contract']['path']))
    require(contract['_binding']['sha256']==run['contract']['sha256'],'Design contract changed')
    require(Path(contract['_binding']['path']).resolve()==resolve(run['contract']['path']).resolve(),'Design contract resolved to a different path')
    # Preserve recorded mount spelling after independently validating the real file.
    contract['_binding']=run['contract']
    source_run_config=validate_recorded_run_binding(Path(run['stage']),contract,run.get('source_run_config'),before,path_resolver=path_resolver)
    catalogue=load(resolve(run['cell_catalogue']['path']))
    require(sha(resolve(run['cell_catalogue']['path']))==run['cell_catalogue']['sha256'],'Bound cell catalogue changed')
    require(run['cell_catalogue']['path'] in before,'Catalogue absent from audit input hashes')
    for lib in catalogue['libraries']:
        require(before.get(lib['runtime_path'])==lib['sha256'],'Catalogue Liberty is not bound in the actual audit inputs')
    ownership_path=resolve(run['ownership']['path']).resolve()
    require(ownership_path.parent.parent==stage.parent,'Ownership belongs to another native run')
    ownership=load(ownership_path);require(sha(ownership_path)==run['ownership']['sha256'],'Ownership changed')
    for key in ('mapped_json','netlist'):
        path=resolve(ownership['provenance'][key]['path']).resolve()
        require(path.is_relative_to(stage.parent),'Mapped ownership provenance belongs to another native run: '+key)
    topology=load(out/'gate-topology.json');require(sha(out/'gate-topology.json')==run['gate_topology_sha256'],'Saved topology changed')
    require(topology==clock_inventory(resolve(run['source_state']['nl']),contract,ownership,catalogue),'Final clock inventory no longer matches saved audit topology')
    require(sha(out/'mapped-gate-topology.json')==run['mapped_gate_topology_sha256'],'Mapped topology receipt changed')
    directories={p.parent.name:p for p in (out/'step').glob('*/clockgate_audit')}
    require(set(directories)==CORNERS,'Missing or unexpected routed timing corner')
    expected_pins=set(topology['FF_clock_pins']);nf=topology['flip_flops'];results={}
    for corner,p in sorted(directories.items()):
        log=(p.parent/'sta.log').read_text()
        require('AUDIT_CLOCK clk PROPAGATED 1' in log and f'AUDIT_CLK_REGISTER_PINS {nf}' in log and 'AUDIT_DONE '+corner in log,'Clock replay did not complete with full propagated coverage: '+corner)
        registers=(p/'clocked-register-pins.rpt').read_text().splitlines()
        require(len(registers)==nf and set(registers)==expected_pins,'Missing/repeated/unexpected FF clock pins: '+corner)
        gate_results=[]
        for name,gate in topology['gates'].items():
            key=gate['report_id'];setup=(p/(key+'-enable-setup.rpt')).read_text();hold=(p/(key+'-enable-hold.rpt')).read_text();pulse=(p/(key+'-pulse-width.rpt')).read_text()
            if gate['enable_constant'] is None:
                require('clock gating-check end-point clocked by clk' in setup and 'clock gating-check end-point clocked by clk' in hold,'Dynamic ICG enable lacks timing paths: '+name)
                require(slack_values(setup) and slack_values(hold),'Missing enable slack: '+name)
            else:
                require(gate['enable_constant']==1 and gate['enable_tie_instance'],'Constant ICG enable is not verified native high')
                require(setup.strip()=='No paths found.' and hold.strip()=='No paths found.','Unexpected timed constant-enable path: '+name)
            for pin in ('clk','q'):
                for edge in ('rise','fall'):
                    text=(p/f'{key}-{pin}-{edge}.rpt').read_text()
                    require('clock clk ('+edge+' edge)' in text and name+'/'+pin.upper() in text,'Missing actual propagated ICG edge trace: '+name+'/'+pin+'/'+edge)
            require(set(re.findall(r'^Pin: (.+)$',pulse,re.M))=={name+'/CLK'} and slack_values(pulse),'Missing/wrong ICG pulse check: '+name)
            values=slack_values(setup)+slack_values(hold)+slack_values(pulse)
            require(values and min(values)>=0 and '(VIOLATED)' not in setup+hold+pulse,'ICG enable/pulse timing violation: '+name)
            gate_results.append({'instance':name,'report_id':key,'enable_constant':gate['enable_constant'],
                'setup_slack_ns':min(slack_values(setup),default=None),'hold_slack_ns':min(slack_values(hold),default=None),
                'pulse_slack_ns':min(slack_values(pulse))})
        reset_results=[]
        for key,reset in topology['reset_checks'].items():
            recovery=(p/f'{key}-recovery.rpt').read_text();removal=(p/f'{key}-removal.rpt').read_text()
            rv=slack_values(recovery);mv=slack_values(removal)
            if reset['dynamic_RX_reset']:
                require(rv and mv and re.search(r'\brecovery\b',recovery,re.I) and re.search(r'\bremoval\b',removal,re.I),'Clocked RX reset lacks recovery/removal coverage: '+reset['instance'])
            for text,values,kind in ((recovery,rv,'recovery'),(removal,mv,'removal')):
                require((values and min(values)>=0 and '(VIOLATED)' not in text) or text.strip()=='No paths found.','Native '+kind+' check is missing or violated: '+reset['instance'])
                if values:
                    endpoints=re.findall(r'^Endpoint: (\S+) \(([^\n]+)\)',text,re.M)
                    require(len(endpoints)==len(values) and all(instance==reset['instance'] and desc==kind+' check against rising-edge clock clk' for instance,desc in endpoints),'Wrong native '+kind+' endpoint identity: '+reset['instance'])
                    require(reset['instance']+'/'+reset['pin']+' ('+reset['master']+')' in text,'Native reset pin/master absent from path: '+reset['instance'])
            reset_results.append({**reset,'report_id':key,'recovery_slack_ns':min(rv,default=None),'removal_slack_ns':min(mv,default=None)})
        rx_resets=[r for r in reset_results if r['dynamic_RX_reset']]
        require(rx_resets,'No dynamic RX reset state coverage')
        pulses=(p/'all-pulse-widths.rpt').read_text();pins=re.findall(r'^Pin: (.+)$',pulses,re.M)
        require(Counter(pins)==Counter({pin:2 for pin in expected_pins}),'Every FF must have exactly two pulse checks: '+corner)
        require(len(slack_values(pulses))==2*nf and min(slack_values(pulses))>=0 and '(VIOLATED)' not in pulses,'FF pulse check absent or violated: '+corner)
        init=(p/'timing-initialization.rpt').read_text();data=slack_values(init)
        require(len(data)>=2 and min(data)>=0 and '(VIOLATED)' not in init,'Data setup/hold timing violation: '+corner)
        vio=(p/'violations.rpt').read_text();coverage=(p/'coverage.rpt').read_text()
        require('(VIOLATED)' not in vio,'Clock-gating/pulse check violation: '+corner)
        require(not re.search(r'Warning:.*(?:no clock|multiple clock|combinational loop)',coverage,re.I),'Clock coverage warning: '+corner)
        # Existing source-bound SDC deliberately leaves asynchronous pad/first-stage
        # arrivals untimed. Enumerate those semantic endpoints; never accept a new
        # unclocked internal path by dropping the coverage report.
        async_q={'core.rx.rx_meta','core.mosi_pipe[0]','core.sck_pipe[0]','core.cs_pipe[0]'}
        async_ff={c['instance']+'/D' for gate in topology['gates'].values()
                  for c in gate['consumers'] if c['q_net'] in async_q}
        require(len(async_ff)==4,'Missing exact asynchronous first-stage state inventory')
        allowed_unconstrained={f'ua[{i}]' for i in range(8)}|{'uo_out[1]'}|async_ff
        endpoint_match=re.search(r'Warning: There are (\d+) unconstrained endpoints\.\n((?:  .+\n)*)',coverage)
        unconstrained=[] if endpoint_match is None else [x.strip() for x in endpoint_match[2].splitlines()]
        if endpoint_match:
            require(len(unconstrained)==int(endpoint_match[1]) and set(unconstrained)<=allowed_unconstrained,'Unexpected unconstrained endpoint: '+corner)
        input_match=re.search(r'Warning: There are (\d+) input ports missing set_input_delay\.\n((?:  .+\n)*)',coverage)
        missing_delays=[] if input_match is None else [x.strip() for x in input_match[2].splitlines()]
        allowed_inputs={'rst_n','ena'}|{f'{p}[{i}]' for p in ('ua','ui_in','uio_in') for i in range(8)}
        if input_match:
            require(len(missing_delays)==int(input_match[1]) and set(missing_delays)<=allowed_inputs,'Unexpected missing input delay: '+corner)
        # Raw end-to-end STA summaries must also have zero setup/hold TNS/WNS.
        for name in ('wns.min.rpt','wns.max.rpt','tns.min.rpt','tns.max.rpt'):
            text=(p.parent/name).read_text();values=re.findall(r'([-+]?\d+(?:\.\d+)?)\s*$',text,re.M)
            require(values and float(values[-1])==0,'Nonzero timing violation summary '+corner+'/'+name)
        dynamic=[g for g in gate_results if g['enable_constant'] is None]
        results[corner]={'ICGs':topology['clock_gates'],'all_TE_native_zero':True,'constant_enabled_ICGs_native_high':True,
            'clock_actual_is_propagated':True,'clocked_FFs':nf,'all_ICG_CLK_Q_edges_traced':True,
            'dynamic_ICG_enable_checks':len(dynamic),'constant_enabled_ICG_setup_hold_inapplicable':len(gate_results)-len(dynamic),
            'FF_pulse_check_count':len(pins),'FF_pulse_pin_count':nf,'targeted_ICG_pulse_check_count':len(gate_results),
            'worst_pulse_slack_ns':min(slack_values(pulses)+[g['pulse_slack_ns'] for g in gate_results]),
            'worst_ICG_setup_slack_ns':min(g['setup_slack_ns'] for g in dynamic),
            'worst_ICG_hold_slack_ns':min(g['hold_slack_ns'] for g in dynamic),
            'worst_data_slacks_ns':data,'native_reset_pin_count':len(reset_results),'dynamic_RX_reset_pin_count':len(rx_resets),'dynamic_RX_recovery_checks':len(rx_resets),'dynamic_RX_removal_checks':len(rx_resets),'worst_RX_recovery_slack_ns':min(r['recovery_slack_ns'] for r in rx_resets),'worst_RX_removal_slack_ns':min(r['removal_slack_ns'] for r in rx_resets),'reset_recovery_removal_violations':0,'reset_results':reset_results,'clockgate_or_pulse_violations':0,'intentional_async_unconstrained_endpoints':unconstrained,'intentional_async_inputs_without_delay':missing_delays,'all_unconstrained_endpoints_in_existing_async_interface':True,'gate_results':gate_results}
    files={str(p.relative_to(out)):sha(p) for p in sorted(out.rglob('*')) if p.is_file() and p.name not in ('summary.json','report-hashes.json')}
    if write:
        save(out/'report-hashes.json',files)
    else:
        require(load(out/'report-hashes.json')==files,'Raw report hashes no longer match recorded evidence')
    summary={'schema_version':2,'mode':'exact_routed_nine_corner_replay','qualified':True,'design_id':run['design_id'],
        'design_contract':run['contract'],'source_stage':run['stage'],'source_state':run['source_state'],'source_run_config':source_run_config,
        'expected_mapping':run['expected_mapping'],'registered_serial_origin':topology['registered_serial_origin'],'cell_catalogue':run['cell_catalogue'],'all_native_topology_and_state_membership_checks_passed':True,
        'exact_pinned_STA_step_replay':True,'inputs_unchanged_during_audit':True,'hashed_input_count':len(before),
        'corner_count':len(results),'report_hashes_sha256':sha(out/'report-hashes.json'),'corners':results}
    if write:
        save(out/'summary.json',summary)
    else:
        require(load(out/'summary.json')==summary,'Stored summary differs from independently validated raw evidence')
    return summary

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--audit',type=Path,required=True);p.add_argument('--check-only',action='store_true');a=p.parse_args()
    s=summarize(a.audit,write=not a.check_only)
    print('PASS',s['design_id'],'corners',s['corner_count'],'FFs',s['expected_mapping']['flip_flops'],
          'worst_hold_ns',min(c['worst_data_slacks_ns'][0] for c in s['corners'].values()),
          'worst_setup_ns',min(c['worst_data_slacks_ns'][1] for c in s['corners'].values()))
