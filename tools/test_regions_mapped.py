#!/usr/bin/env python3
"""Source-bound mandatory public-pin tests of actual synthesized v2 netlist."""
from pathlib import Path
import sys,json,shutil
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT/'scripts'))
from halfduplex_acceptance import *
from design_contract import load_contract
require(len(sys.argv)==2,'usage: test_regions_mapped.py RUN');run=path(sys.argv[1]);steps=list(run.glob('*-yosys-synthesis'));require(len(steps)==1,'Exactly one synthesis stage required');step=steps[0]
contract=load_contract(ROOT/'physical/design_2pin.json');receipt=verify_synthesis_binding(step,contract)
nl=step/'tt_um_dvirdc_gf180_diff8.nl.v';nj=nl.with_suffix('.v.json');structure=derive_structure(nj,contract)
base=ROOT/'build/regions-evidence'/(run.name+'-mapped');out=new_attempt(base)
pdk=ROOT.parent/'toolchain/pdk/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/verilog'
original=[nl,nj,receipt,pdk/'primitives.v',pdk/'gf180mcu_fd_sc_mcu7t5v0.v',ROOT/'physical/design_2pin.json',ROOT/'tools/synthesize_balanced_clockgate.py']
extra_inputs=[path(p) for p in structure['registered_serial']['catalogue_files_sha256']]+[Path(p) for p in structure['registered_serial']['library_files_sha256']]
external_before={str(p):sha(p) for p in original+extra_inputs}
for p in original:shutil.copy2(p,out/p.name)
inputs=[out/nl.name,ROOT/'sim/phy_behavioral.v',out/'primitives.v',out/'gf180mcu_fd_sc_mcu7t5v0.v'];before=source_hashes()
suites={name:run_suite(out,name,inputs,['-DFUNCTIONAL']) for name in ('baseline_public','two_node_public')}
unchanged=before==source_hashes() and external_before=={str(p):sha(p) for p in original+extra_inputs}
files=[ROOT/f for f in SOURCE_FILES]+[path(p) for p in structure['registered_serial']['catalogue_files_sha256']]+[p for p in out.iterdir() if p.suffix!='.vvp']
summary={'schema_version':2,'design_id':DESIGN,'kind':'actual_mapped','run':relative(run),'simulation_inputs':[relative(p) for p in inputs],'copy_chain':[{'source':str(p),'copy':relative(out/p.name),'sha256':external_before[str(p)]} for p in original],'passed':all(x['passed'] for x in suites.values()) and unchanged,'tests':sum(x['tests'] for x in suites.values()),'tests_passed':sum(x['tests'] for x in suites.values()),'boundary_tests':0,'inventory':INVENTORY,'inventory_sha256':inventory_sha(),'source_sha256':before,'inputs_unchanged':unchanged,'input_sha256':{**before,**external_before},'files_sha256':hashes(files),'suites':suites,'netlist_sha256':sha(nl),'netlist_json_sha256':sha(nj),'design_contract_sha256':contract['_binding']['sha256'],'structural':structure,'scope':__doc__}
(out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n');(base/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
print(json.dumps({'passed':summary['passed'],'tests':summary['tests'],'output':str(out),'structural_counts':{k:v for k,v in structure.items() if k!='gate_consumers'}},indent=2));raise SystemExit(0 if summary['passed'] else 1)
