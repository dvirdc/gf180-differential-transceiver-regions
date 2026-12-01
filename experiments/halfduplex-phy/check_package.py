#!/usr/bin/env python3
"""Validate the exact half-duplex package and fresh electrical evidence.

Raw waveforms are intentionally not in the portable package. Their hashes remain
recorded in every result; --verify-local-waves additionally rehashes ignored local
wave.dat files. This distinction is returned explicitly, never inferred away.
"""
from pathlib import Path
import argparse,hashlib,itertools,json,re
from gf_analog_tools import PDK,PDK_REVISION
P=Path(__file__).resolve().parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
read=lambda p:json.loads(p.read_text())

def require(value,message):
    if not value: raise AssertionError(message)

def validate(require_electrical=True,verify_local_waves=False,verify_models=True):
    m=read(P/'manifest.json')
    require(m['schema']==1 and m['kind']=='gf180_halfduplex_phy','Unsupported manifest')
    for name,expected in m['files_sha256'].items():
        path=P/name
        require(path.is_file(),f'Missing {name}')
        require(sha(path)==expected,f'Changed {name}')
    for name,expected in m['repository_inputs_sha256'].items():
        require(sha(P.parents[1]/name)==expected,f'Changed root input {name}')
    require(m['selected_macro_um']==[140,67],'Unexpected macro dimensions')
    require(m['device_counts']=={'nfet_03v3':13,'pfet_03v3':13,'ppolyf_u_1k':13},'Unexpected devices')
    v=read(P/'evidence/verification.json'); g=read(P/'evidence/geometry-check.json')
    gds_hash=sha(P/'selected/gf180_diff_phy.gds'); lef_hash=sha(P/'selected/gf180_diff_phy.lef')
    ref_hash=sha(P/'inputs/phy_reference.spice'); pex_hash=sha(P/'evidence/pex/phy_pex.spice')
    require(v['passed'] and v['devices']==39 and v['drc_errors']==0,'Native exact-GDS verification failed')
    require(v['gds_sha256']==gds_hash and v['lef_sha256']==lef_hash and v['pex_sha256']==pex_hash,'Layout/PEX hash mismatch')
    require(v['reference_spice_sha256']==ref_hash,'LVS reference mismatch')
    require(g['passed'] and g['gds_sha256']==gds_hash and g['lef_sha256']==lef_hash and g['pin_windows_checked']==8,'LEF geometry mismatch')
    report=(P/'evidence/reimport/lvs.rpt').read_text()
    require('Final result: Circuits match uniquely.' in report,'LVS is not unique')
    require(not re.search(r'gf180_diff_phy is a black box',report,re.I),'PHY black box forbidden')
    require(re.search(r'Number of devices: 39\s*\|Number of devices: 39',report),'39-device LVS block missing')
    require(v['pdk_revision']==PDK_REVISION,'Wrong PDK revision')
    if verify_models:
        for name,value in v['technology_sha256'].items():require(sha(PDK/name)==value,f'PDK technology changed: {name}')
    specs=[('transient-pex',60,{0.0},pex_hash),('transient-pex-selfecho',60,{0.0},pex_hash),('transient-schematic',300,{0.0,-10.0,10.0,-20.0,20.0},ref_hash)]
    base={(c,t,v,b,vh) for c in ['typical','ff','ss','fs','sf'] for t,v in [(25,3.3),(-40,3.6),(125,3.0)] for b in [0,1] for vh in [3.3,5.0]}
    measurements={}; waves_verified=0
    for label,count,offsets,net_hash in specs:
        directory=P/'evidence'/label
        if not (directory/'summary.json').exists():
            require(not require_electrical,f'Missing mandatory electrical evidence: {label}')
            continue
        s=read(directory/'summary.json')
        require(s['passed'] and s['complete_60_case_PVT_per_offset'],'Incomplete/failed '+label)
        require(s['cases']==count and len(s['results'])==count,'Wrong case count '+label)
        require(s['netlist_sha256']==net_hash==sha(directory/'input.spice'),'Wrong electrical input '+label)
        require(s['input_unchanged_during_run'],'Input changed during '+label)
        require(s['pdk_revision']==PDK_REVISION,'Wrong electrical PDK '+label)
        require(sha(directory/'executed_test_script.py')==s['test_script_sha256'],'Executed test source mismatch '+label)
        require(s['switch_spice_sha256']==sha(P.parents[1]/'analog/access-switch/tt_asw_5v0.spice'),'Switch netlist mismatch '+label)
        if verify_models:
            for name,value in s['model_sha256'].items():require(sha(PDK/'libs.tech/ngspice'/name)==value,f'SPICE model changed: {name}')
        assumptions=s['assumptions']
        require(assumptions['active_diff_bounds_V']==[.07,.35],'Changed swing criterion '+label)
        require(assumptions['logic_low_high_fraction_VDD']==[.2,.8],'Changed logic criterion '+label)
        require(assumptions['CM_bounds_fraction_VDD']==[.35,.65],'Changed common-mode criterion '+label)
        require(assumptions['TX_enable_pre_post_guard_bits']==2 and assumptions['baud']==100000,'Changed timing assumptions '+label)
        expected={(*x,o) for x in base for o in offsets}
        actual={(r['corner'],r['temperature_C'],r['supply_V'],r['boost'],r['switch_VAPWR_V'],r['receiver_offset_mV']) for r in s['results']}
        require(actual==expected and len(actual)==count,'Missing/duplicated PVT case '+label)
        swings=[]; settling=[]; decision_count=0
        for r in s['results']:
            case=directory/r['name']; ident=label+'/'+r['name']
            require(r['passed'],ident+' failed')
            for file,key in [('test.spice','deck_sha256'),('ngspice.log','log_sha256'),('samples.json','samples_sha256')]:
                require(sha(case/file)==r[key],ident+' changed '+file)
            require(re.fullmatch(r'[0-9a-f]{64}',r['wave_sha256']) is not None,ident+' invalid recorded waveform hash')
            if verify_local_waves:
                wave=P/'build'/label/r['name']/'wave.dat'
                require(wave.exists() and sha(wave)==r['wave_sha256'],ident+' local waveform mismatch'); waves_verified+=1
            samples=read(case/'samples.json')
            endpoints=['a'] if label=='transient-pex-selfecho' else ['a','b']
            count_expected=30*len(endpoints)**2
            require(len(samples)==r['checked_bit_decisions']==count_expected,ident+' wrong samples')
            require({(x['sender'],x['receiver'],x['bit_index']) for x in samples}=={(a,b,i) for a in endpoints for b in endpoints for i in range(30)},ident+' duplicated/missing bit samples')
            data={'a':[0xa5,0,255],'b':[0x5a,255,0]}
            for x in samples:
                byte=data[x['sender']][x['bit_index']//10]; phase=x['bit_index']%10
                expected_bit=0 if phase==0 else 1 if phase==9 else (byte>>(phase-1))&1
                require(x['expected']==expected_bit,ident+' incorrect expected data')
                nominal_time=({'a':40e-6,'b':420e-6}[x['sender']]+(x['bit_index']+.5)*1e-5)
                require(nominal_time-1e-12<=x['sample_time_s']<=nominal_time+50.1e-9,ident+' incorrect bit-center timing')
            decision_count+=len(samples)
            for x in samples:
                diff=x['differential_V']; high=x['expected']==1; out=x['output_V']; supply=r['supply_V']
                require(x['passed'] and .07<=abs(diff)<=.35 and (diff>0)==high,ident+' bad sampled swing/polarity')
                require(out>=.8*supply if high else out<=.2*supply,ident+' bad sampled logic')
            require(r['active_differential_min_V']>=.07 and r['active_differential_max_V']<=.35,ident+' failed swing bound')
            require(r['idle_differential_min_V']>0 and r['disabled_toggle_min_output_V']>=.8*r['supply_V'],ident+' failed disabled idle')
            require(r['common_mode_min_V']>.35*r['supply_V'] and r['common_mode_max_V']<.65*r['supply_V'],ident+' failed CM bound')
            for event in r['settling']:
                require(event['passed'] and event['last_out_of_tolerance_after_event_s']<=1e-5,ident+' failed one-bit settling criterion')
                settling.append(event['last_out_of_tolerance_after_event_s'])
            swings.extend([r['active_differential_min_V'],r['active_differential_max_V']])
        require(decision_count==s['checked_bit_decisions'],label+' total sample mismatch')
        measurements[label]={'cases':count,'checked_bit_decisions':decision_count,'active_differential_min_V':min(swings),'active_differential_max_V':max(swings),'maximum_settling_s':max(settling),'receiver_offsets_mV':sorted(offsets)}
    negative_validation=None
    negative_path=P/'evidence/transient-negative-open-peer'
    if (negative_path/'summary.json').exists():
        negative=read(negative_path/'summary.json')
        require(negative['passed'] is False and negative['expected_negative_control'] is True and negative['negative_control_passed'] is True,'Negative control relabeled or failed')
        require(negative['source_pex_sha256']==pex_hash,'Negative control PEX mismatch')
        for file,key in [('test.spice','deck_sha256'),('ngspice.log','log_sha256'),('samples.json','samples_sha256'),('executed_test_script.py','test_script_sha256'),('reproduce.py','reproducer_sha256')]:
            require(sha(negative_path/file)==negative[key],'Negative control changed '+file)
        samples=read(negative_path/'samples.json'); local=[x for x in samples if x['path']=='local_analog_echo']; remote=[x for x in samples if x['path']=='remote']
        require(len(local)==60 and all(x['passed'] for x in local) and len(remote)==60 and all(not x['passed'] for x in remote),'Wrong expected negative-control behavior')
        negative_validation={'cases':1,'corner':'typical','temperature_C':25,'supply_V':3.3,'boost':0,'switch_VAPWR_V':3.3,'checked_bit_decisions':120,'local_passes':60,'remote_expected_failures':60,'underlying_result_passed':False,'additional_to_420_mandatory_runs':True}
    else:
        require(not require_electrical,'Missing remote-continuity negative control')
    guards=read(P/'evidence/continuous-guard-readback.json')
    require(set(guards)=={'transient-pex','transient-pex-selfecho'},'Wrong continuous-guard evidence sets')
    for label,r in guards.items():
        require(r['passed'] and r['continuous_high_threshold']==.8 and r['minimum_receiver_output_fraction_VDD_during_all_direction_guards']>=.8,'Continuous guard output failed '+label)
        require(r['analyzer_sha256']==sha(P/'analyze_guards.py'),'Guard analyzer source mismatch')
        source=P/'evidence'/label/'summary.json'
        require(r['source_summary_sha256']==sha(source),'Guard source summary mismatch '+label)
        expected_wave_hashes={x['name']:x['wave_sha256'] for x in read(source)['results']}
        require(r['waveform_sha256']==expected_wave_hashes,'Guard waveform bindings mismatch '+label)
    if require_electrical:
        require(all(label in measurements for label,*_ in specs) and m['qualifications']['electrical_complete'],'Electrical qualification incomplete')
    return {'passed':True,'integrity_passed':True,'electrical_complete':all(label in measurements for label,*_ in specs),'files_checked':len(m['files_sha256']),
            'files_sha256':m['files_sha256'],'file_hash_base':'experiments/halfduplex-phy',
            'gds_sha256':gds_hash,'lef_sha256':lef_hash,'reference_sha256':ref_hash,'pex_sha256':pex_hash,'measurements':measurements,
            'continuous_guard_validation':guards,'negative_control_validation':negative_validation,
            'current_models_checked':verify_models,'wave_hash_verification':'rehash_of_local_raw_waveforms' if verify_local_waves else 'recorded_hash_only_raw_waveforms_excluded_from_portable_package',
            'local_waveforms_verified':waves_verified,'qualifications':m['qualifications'],
            'limitations':['Standalone all-deck KLayout has seven whole-die density findings; this validator does not waive them.','Finite powered-link PVT/load/offset tests do not prove statistical mismatch yield, power-off tolerance, package/board behavior, or full post-fill operation.']}

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--allow-pending',action='store_true')
    parser.add_argument('--verify-local-waves',action='store_true')
    parser.add_argument('--skip-models',action='store_true',help='Integrity-only environment without installed PDK; reported explicitly')
    args=parser.parse_args()
    print(json.dumps(validate(not args.allow_pending,args.verify_local_waves,not args.skip_models),indent=2))
