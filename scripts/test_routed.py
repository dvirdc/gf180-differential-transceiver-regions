#!/usr/bin/env python3
"""Actual routed v2 netlist public-pin suites in FUNCTIONAL and partial nominal
specify modes. Pinned unmodified GF180 cell models; unsupported ifnone notices
are recorded. Neither mode is SDF, STA, analog or PEX qualification.
"""
from pathlib import Path
import os,json,sys,shutil
from halfduplex_acceptance import *
require(len(sys.argv)==2,'usage: test_routed.py RUN');run=path(sys.argv[1]);revision='1689ac3f2dc763876eaf967227c7dfe831b031ae'
pdk=Path(os.environ.get('PDK_ROOT',str(ROOT.parent/'toolchain/pdk/gf180mcuD')))
if (pdk/'gf180mcuD').is_dir():pdk=pdk/'gf180mcuD'
manifest=pdk.parent/'GF26E_PDK.json'
require(revision in str(pdk.resolve()) or manifest.is_file() and json.loads(manifest.read_text()).get('revision')==revision,'Pinned GF26e PDK required')
netlists=list(run.glob('*-openroad-fillinsertion/*.pnl.v'));require(len(netlists)==1,'One final filled powered netlist required');nl=netlists[0]
lib=pdk/'libs.ref/gf180mcu_fd_sc_mcu7t5v0/verilog';original=[nl,lib/'primitives.v',lib/'gf180mcu_fd_sc_mcu7t5v0.v'];external_before={str(p):sha(p) for p in original}
base=ROOT/'build/rtl'/run.name;out=new_attempt(base)
for p in original:shutil.copy2(p,out/p.name)
inputs=[out/nl.name,ROOT/'sim/phy_behavioral.v',out/'primitives.v',out/'gf180mcu_fd_sc_mcu7t5v0.v'];before=source_hashes();modes={}
for mode,flags in [('functional',['-DFUNCTIONAL']),('nominal_specify',['-gspecify'])]:
 dest=out/mode;dest.mkdir();suites={name:run_suite(dest,name,inputs,['-DUSE_POWER_PINS',*flags]) for name in ('baseline_public','two_node_public')}
 modes[mode]={'passed':all(v['passed'] for v in suites.values()),'tests':sum(x['tests'] for x in suites.values()),'suites':suites}
unchanged=before==source_hashes() and external_before=={str(p):sha(p) for p in original};allpass=all(v['passed'] for v in modes.values())
files=[ROOT/f for f in SOURCE_FILES]+[p for p in out.rglob('*') if p.is_file() and p.suffix!='.vvp']
summary={'schema_version':2,'design_id':DESIGN,'kind':'routed','run':relative(run),'simulation_inputs':[relative(p) for p in inputs],'copy_chain':[{'source':str(p),'copy':relative(out/p.name),'sha256':external_before[str(p)]} for p in original],'passed':allpass and unchanged,'all_modes_passed':allpass,'tests':85,'boundary_tests':0,'inventory':INVENTORY,'inventory_sha256':inventory_sha(),'source_sha256':before,'inputs_unchanged':unchanged,'input_sha256':{**before,**external_before},'files_sha256':hashes(files),'modes':modes,'netlist_sha256':sha(nl),'pdk_revision':revision,'scope':__doc__}
(out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n');(base/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
print(json.dumps({'passed':summary['passed'],'tests_per_mode':85,'output':str(out)},indent=2));raise SystemExit(0 if summary['passed'] else 1)
