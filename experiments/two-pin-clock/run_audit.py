#!/usr/bin/env python3
"""Replay one completed final STA step with strict two-pin clock qualification.

Run inside tools/run_librelane.py. No design, constraint or release input is edited.
"""
from pathlib import Path
import argparse
import datetime
import json
import sys
from clock_common import ROOT, CORNERS, require, sha, load, save, clock_inventory
sys.path.insert(0,str(ROOT/'tools'))
from design_contract import load_contract, contract_inputs
from clock_config_binding import validate_run_binding


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--stage',required=True,type=Path)
    p.add_argument('--design-contract',required=True,type=Path)
    p.add_argument('--ownership',required=True,type=Path)
    p.add_argument('--out',required=True,type=Path)
    p.add_argument('--cell-catalogue',required=True,type=Path)
    a=p.parse_args();stage=a.stage.resolve();out=a.out.resolve()
    from librelane.common import get_script_dir
    from librelane.steps.openroad import STAPostPNR
    require('stapostpnr' in stage.name and (stage/'state_out.json').is_file(),'Require a completed final STAPostPNR stage')
    require(stage.is_relative_to(ROOT/'physical/runs'),'STA stage must belong to this checkout')
    require(out.is_relative_to(ROOT/'build') and not out.exists(),'Use a fresh repository build directory')
    contract=load_contract(a.design_contract);cfg=load(stage/'config.json');state=load(stage/'state_in.json')
    run_binding=validate_run_binding(stage,contract)
    run_cfg=load(stage.parent/'resolved.json')
    catalogue=load(a.cell_catalogue)
    catalogue_path=a.cell_catalogue.resolve()
    require(catalogue_path.is_relative_to(ROOT),'Cell catalogue must be source-bound in this repository')
    require(contract['other_inputs_sha256'].get(str(catalogue_path.relative_to(ROOT)))==sha(catalogue_path),'Cell catalogue is not bound by the reviewed design contract')
    for library in catalogue['libraries']:
        require(sha(library['runtime_path'])==library['sha256'],'Pinned catalogue Liberty changed')
    require(a.ownership.resolve().parent.parent==stage.parent,'Ownership belongs to a different native run')
    ownership=load(a.ownership);require(ownership.get('schema_version')==2,'Require reviewed contract-bound region ownership')
    require(ownership['design_contract']==contract['_binding'],'Ownership contract hash differs')
    bound={stage/'config.json',stage/'state_in.json',stage/'state_out.json',a.ownership.resolve(),a.design_contract.resolve()}
    bound.add(stage.parent/'resolved.json')
    bound.add(catalogue_path)
    bound.update(Path(l['runtime_path']) for l in catalogue['libraries'])
    bound.update(contract_inputs(contract));bound.add(ROOT/'tools/design_contract.py')
    for key,entry in ownership['provenance'].items():
        path=Path(entry['path']).resolve();require(path.is_file() and sha(path)==entry['sha256'],'Ownership input changed: '+key)
        bound.add(path)
    for key in ('mapped_json','netlist'):
        require(Path(ownership['provenance'][key]['path']).resolve().is_relative_to(stage.parent),'Mapped ownership input belongs to a different native run: '+key)
    mapped_path=Path(ownership['provenance']['netlist']['path'])
    mapped_topology=clock_inventory(mapped_path,contract,ownership,catalogue)
    nl=Path(state['nl']);topology=clock_inventory(nl,contract,ownership,catalogue)
    # Only the pinned real extracted views are accepted; no placement estimate mode.
    require(set(state['spef'])=={'min_*','nom_*','max_*'},'Require three actual extracted SPEF views')
    def add_paths(value):
        if isinstance(value,dict):
            for item in value.values(): add_paths(item)
        elif isinstance(value,list):
            for item in value: add_paths(item)
        elif isinstance(value,str) and value.startswith('/'):
            path=Path(value);require(path.is_file(),'Missing bound input '+value);bound.add(path)
    for key in ('nl','odb','sdc','spef'): add_paths(state[key])
    for key in ('CELL_LIBS','PAD_LIBS','EXTRA_LIBS','SIGNOFF_SDC_FILE'):
        add_paths(cfg[key])
    for key in ('VERILOG_FILES','PNR_SDC_FILE','SIGNOFF_SDC_FILE'):
        add_paths(run_cfg[key])
    script_dir=Path(get_script_dir())
    # Bind the pinned Tcl support actually available to the replay, not just its entrypoint.
    bound.update(script_dir.joinpath('openroad').rglob('*.tcl'))
    from librelane.steps import openroad
    bound.add(Path(openroad.__file__))
    base=Path(__file__).resolve().parent
    bound.update(base.glob('*.py'));bound.add(base/'audit_body.tcl')
    out.mkdir(parents=True)
    wrapper=out/'audit-wrapper.tcl'
    def tcl(value):
        value=str(value);require(not any(c in value for c in '{}\n\r'),'Unsupported Tcl path or instance character');return '{'+value+'}'
    resets=' '.join('{'+tcl(key)+' '+tcl(r['instance'])+' '+tcl(r['pin'])+'}' for key,r in topology['reset_checks'].items())
    entries=' '.join('{'+tcl(g['report_id'])+' '+tcl(name)+'}' for name,g in topology['gates'].items())
    wrapper.write_text('source $::env(SCRIPTS_DIR)/openroad/sta/corner.tcl\n'
        +'set audit_dir [file join '+tcl(out/'step')+' $corner_name clockgate_audit]\n'
        +'file mkdir $audit_dir\nset audit_expected_ffs '+str(topology['flip_flops'])+'\n'
        +'set audit_reset_checks {'+resets+'}\nset audit_gates {'+entries+'}\nsource '+tcl(base/'audit_body.tcl')+'\n')
    bound.add(wrapper)
    before={str(path):sha(path) for path in sorted(bound)}
    save(out/'input-hashes.json',before);save(out/'gate-topology.json',topology)
    save(out/'mapped-gate-topology.json',mapped_topology)
    run={'schema_version':2,'mode':'exact_routed_nine_corner_replay','recorded_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),
         'stage':str(stage),'contract':contract['_binding'],'ownership':{'path':str(a.ownership.resolve()),'sha256':sha(a.ownership)},
         'cell_catalogue':{'path':str(catalogue_path),'sha256':sha(catalogue_path)},'design_id':contract['design_id'],'top':contract['top'],'expected_mapping':contract['expected_mapping'],
         'corners':sorted(CORNERS),'source_state':state,'source_config_sha256':sha(stage/'config.json'),'source_run_config':run_binding,
         'gate_topology_sha256':sha(out/'gate-topology.json'),'mapped_gate_topology_sha256':sha(out/'mapped-gate-topology.json')}
    save(out/'audit-input.json',run)
    class AuditStep(STAPostPNR):
        def get_script_path(self): return str(wrapper)
    step=AuditStep.load(stage/'config.json',str(stage/'state_in.json'),pdk_root='/pdk')
    try:
        step.start(step_dir=str(out/'step'))
    finally:
        after={str(path):sha(path) for path in sorted(bound)}
        save(out/'input-hashes-after.json',after)
    require(before==after,'A bound clock-audit input changed during execution')
    run.update(completed_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),replay_completed=True,
               inputs_unchanged=True,hashed_input_count=len(before))
    save(out/'audit-input.json',run)
    print(json.dumps({'out':str(out),'replay_completed':True,'corners':9,'next':'summarize_audit.py --audit '+str(out)}))

if __name__=='__main__': main()
