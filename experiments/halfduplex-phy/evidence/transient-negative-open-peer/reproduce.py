#!/usr/bin/env python3
"""Reproduce the expected remote-link failure with intact local analog echo."""
from pathlib import Path
import importlib.util,json,subprocess,sys
out=Path(__file__).resolve().parent
experiment=out.parents[1]
sys.path.insert(0,str(experiment))
spec=importlib.util.spec_from_file_location('executed_harness',out/'executed_test_script.py')
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
baseline=out.parent/'transient-pex/typical_T25_V3.3_b0_vh3.3_offset+0mV/test.spice'
lines=baseline.read_text().splitlines()
removed=[s for s in lines if s.startswith('xsbp ') or s.startswith('xsbn ')]
assert len(removed)==2
(out/'test.spice').write_text('\n'.join('* NEGATIVE CONTROL: '+s if s in removed else s for s in lines)+'\n')
p=subprocess.run(['ngspice','-b','test.spice'],cwd=out,text=True,capture_output=True,timeout=300)
(out/'ngspice.log').write_text(p.stdout+p.stderr)
assert p.returncode==0
r=m.result_analysis(m.decode(out/'wave.dat'),3.3)
samples=r.pop('samples')
(out/'samples.json').write_text(json.dumps(samples,indent=2)+'\n')
local=[s for s in samples if s['path']=='local_analog_echo']
remote=[s for s in samples if s['path']=='remote']
assert len(local)==60 and all(s['passed'] for s in local)
assert len(remote)==60 and all(not s['passed'] for s in remote)
assert r['passed'] is False
r.update(expected_negative_control=True,negative_control_passed=True,
 fault='Removed both B shuttle-access switch instances; local analog paths remain intact.',
 expected='Remote low bits must fail; local self-echo must remain correct.',
 assertions={'local_echo_passing':60,'local_echo_total':60,'remote_failing':60,'remote_total':60,'simulation_result_passed_remains_false':True},
 failed_remote_bits=60,failed_local_bits=0,
 deck_sha256=m.sha(out/'test.spice'),source_pex_sha256=m.sha(experiment/'build/layout/pex/phy_pex.spice'),
 test_script_sha256=m.sha(out/'executed_test_script.py'),executed_test_script=str((out/'executed_test_script.py').resolve()),
 reproducer_sha256=m.sha(Path(__file__)),wave_sha256=m.sha(out/'wave.dat'),log_sha256=m.sha(out/'ngspice.log'),samples_sha256=m.sha(out/'samples.json'))
for name in ['summary.json','result.json']:(out/name).write_text(json.dumps(r,indent=2)+'\n')
print(json.dumps({k:r[k] for k in ['passed','expected_negative_control','negative_control_passed','assertions']},indent=2))
