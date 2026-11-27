#!/usr/bin/env python3
"""Launch an isolated region-placement run with immutable prelaunch receipts."""
from pathlib import Path
import argparse, datetime, hashlib, json, re, shutil, subprocess

ROOT = Path(__file__).resolve().parents[1]
p = argparse.ArgumentParser(description=__doc__)
p.add_argument('tag')
p.add_argument('--reason', required=True)
p.add_argument('--to-step')
p.add_argument('--from-step')
p.add_argument('--initial-state', type=Path)
p.add_argument('--phase')
a = p.parse_args()
assert re.fullmatch(r'regions_\d+', a.tag), 'Use regions_NN'
assert bool(a.from_step) == bool(a.initial_state) == bool(a.phase), 'Resume requires from-step, initial-state and unique phase'
if a.phase: assert re.fullmatch(r'[a-z0-9-]+', a.phase)
run = ROOT/'physical/runs'/a.tag
config = ROOT/'physical'/(a.tag+'.json')
assert config.is_file()
assert a.from_step or not run.exists(), 'Fresh run tag required'
out = ROOT/'build/regions-evidence'; out.mkdir(parents=True, exist_ok=True)
label = a.tag + ('-'+a.phase if a.phase else '')
receipt = out/(label+'-inputs.json')
assert not receipt.exists(), 'Refusing to overwrite prelaunch receipt'
files = {ROOT/n for n in [
 'physical/signoff.sdc','physical/magicrc','physical/tt_analog_2x2.def','physical/phy_reference.spice',
 'rtl/diff8_digital.v','rtl/diff8_uart_tx.v','rtl/diff8_uart_rx.v','rtl/tt_um_dvirdc_gf180_diff8.v','rtl/gf180_diff_phy_blackbox.v',
 'build/physical/phy/gf180_diff_phy.gds','build/physical/phy/gf180_diff_phy.lef',
 'tools/run_librelane.py','tools/gf180_balanced_clockgate_flow.py','tools/synthesize_balanced_clockgate.py',
 'tools/gf180_regions_flow.py','tools/classify_regions.py','tools/place_regions.py','tools/audit_regions.py','tools/run_regions_trial.py']}
files.add(config)
for pattern in ['physical/regions*.json']:
 files.update(ROOT.glob(pattern))
sha = lambda f: hashlib.sha256(f.read_bytes()).hexdigest()
if a.initial_state:
 statepath = a.initial_state.resolve(); files.add(statepath)
 original=json.loads((out/(a.tag+'-inputs.json')).read_text())
 for name, expected in original['inputs_sha256'].items():
  assert sha(ROOT/name)==expected, 'Original input changed: '+name
 def views(value):
  if isinstance(value,dict):
   for key,v in value.items():
    if key != 'metrics': views(v)
  elif isinstance(value,list):
   for v in value: views(v)
  elif isinstance(value,str) and value.startswith('/work/') and (ROOT/value[6:]).is_file(): files.add(ROOT/value[6:])
 views(json.loads(statepath.read_text()))
cmd=['python3','tools/run_librelane.py','python3','tools/gf180_regions_flow.py',
 '--manual-pdk','--pdk-root','/pdk','--pdk','gf180mcuD','--scl','gf180mcu_fd_sc_mcu7t5v0','--run-tag',a.tag]
if a.from_step: cmd += ['--from',a.from_step,'--with-initial-state',str(statepath.relative_to(ROOT))]
if a.to_step: cmd += ['--to',a.to_step]
cmd += [str(config.relative_to(ROOT))]
record={'run':a.tag,'recorded_before_flow':True,
 'recorded_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),
 'base_commit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip(),
 'git_status_before':subprocess.check_output(['git','status','--short'],cwd=ROOT,text=True),
 'pdk_revision':'1689ac3f2dc763876eaf967227c7dfe831b031ae',
 'reason':a.reason,'command':cmd,
 'inputs_sha256':{str(f.relative_to(ROOT)):sha(f) for f in sorted(files)}}
receipt.write_text(json.dumps(record,indent=2)+'\n')
snapshot=out/(label+'-source'); snapshot.mkdir()
for f in sorted(files):
 if 'runs' not in f.relative_to(ROOT).parts:
  dest=snapshot/f.relative_to(ROOT); dest.parent.mkdir(parents=True,exist_ok=True); shutil.copy2(f,dest)
log=ROOT/'build'/(label+'.log')
with log.open('w') as output:
 result=subprocess.run(cmd,cwd=ROOT,stdout=output,stderr=subprocess.STDOUT)
record.update(returncode=result.returncode,finished_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),
 log_sha256=sha(log),inputs_unchanged=all((ROOT/name).is_file() and sha(ROOT/name)==h for name,h in record['inputs_sha256'].items()))
(out/(label+'-result.json')).write_text(json.dumps(record,indent=2)+'\n')
print('flow_exit',result.returncode)
print('\n'.join(log.read_text().splitlines()[-30:]))
raise SystemExit(result.returncode)
