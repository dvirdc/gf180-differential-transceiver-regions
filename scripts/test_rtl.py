#!/usr/bin/env python3
"""Run mandatory v2 public-pin, separate seeded-boundary and host suites."""
from pathlib import Path
import json,subprocess,sys
from halfduplex_acceptance import *
out=new_attempt(ROOT/'build/rtl/halfduplex-v2');before=source_hashes()
inputs=[ROOT/n for n in RTL]+[ROOT/'sim/phy_behavioral.v']
suites={name:run_suite(out,name,inputs) for name in TOPS}
host=subprocess.run([sys.executable,str(ROOT/'host/test_diff8.py'),'-v'],capture_output=True,text=True)
log=out/'host-protocol.log';log.write_text(host.stdout+host.stderr)
suites['host_protocol']={**parse_log(log.read_text(),'host_protocol',host.returncode),'simulation_log':relative(log)}
files=[ROOT/f for f in SOURCE_FILES]+list(out.glob('*.log'))
summary={'schema_version':2,'design_id':DESIGN,'kind':'rtl','simulation_inputs':[relative(p) for p in inputs],'passed':all(r['passed'] for r in suites.values()) and before==source_hashes(),'tests':sum(x['tests'] for x in suites.values()),'public_tests':85,'boundary_tests':7,'host_tests':8,'inventory':INVENTORY,'inventory_sha256':inventory_sha(),'source_sha256':before,'input_sha256':before,'inputs_unchanged':before==source_hashes(),'suites':suites,'files_sha256':hashes(files),'scope':__doc__}
(out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
(ROOT/'build/rtl/summary.json').write_text(json.dumps(summary,indent=2)+'\n')
(ROOT/'build/rtl/simulation.log').write_text(''.join(path(r['simulation_log']).read_text() for r in suites.values()))
print(json.dumps({'passed':summary['passed'],'tests':summary['tests'],'output':str(out)},indent=2))
raise SystemExit(0 if summary['passed'] else 1)
