#!/usr/bin/env python3
"""Launch an isolated region-placement run with immutable prelaunch receipts."""
from pathlib import Path
import argparse, datetime, hashlib, json, re, shutil, subprocess
from design_contract import load_contract, validate_config_rtl, contract_inputs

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
configuration = json.loads(config.read_text())

def config_input(value):
 # LibreLane resolves dir:: relative to the selected config, not the shell cwd.
 assert isinstance(value, str) and value.startswith('dir::'), value
 path = (config.parent / value[5:]).resolve()
 assert path.is_relative_to(ROOT) and path.is_file(), 'Missing local config input: '+str(path)
 return path

def config_inputs(value):
 if isinstance(value, dict):
  for item in value.values(): yield from config_inputs(item)
 elif isinstance(value, list):
  for item in value: yield from config_inputs(item)
 elif isinstance(value, str) and value.startswith('dir::'):
  yield config_input(value)

frame = config_input(configuration['FP_DEF_TEMPLATE'])
regions = config_input(configuration['REGIONS_FILE'])
contract_path = config_input(configuration['DESIGN_CONTRACT']) if configuration.get('DESIGN_CONTRACT') else None
contract = load_contract(contract_path) if contract_path else None
if int(a.tag.split('_')[1]) >= 200 and contract is None:
 raise RuntimeError('New design trials require an explicit reviewed DESIGN_CONTRACT')
if configuration.get('SYNTH_BALANCED_CLOCK_DISCOVERY'):
 raise RuntimeError('Discovery-only synthesis cannot be launched as a physical region trial')
if contract:
 validate_config_rtl(contract, [config_input(v) for v in configuration['VERILOG_FILES']])
assert a.from_step or not run.exists(), 'Fresh run tag required'
out = ROOT/'build/regions-evidence'; out.mkdir(parents=True, exist_ok=True)
label = a.tag + ('-'+a.phase if a.phase else '')
receipt = out/(label+'-inputs.json')
snapshot=out/(label+'-source')
log=ROOT/'build'/(label+'.log')
result_path=out/(label+'-result.json')
assert not any(path.exists() for path in [receipt, snapshot, log, result_path]), 'Refusing to overwrite trial evidence'
files = {ROOT/n for n in [
 'tools/run_librelane.py','tools/gf180_balanced_clockgate_flow.py','tools/synthesize_balanced_clockgate.py',
 'tools/gf180_regions_flow.py','tools/classify_regions.py','tools/place_regions.py','tools/audit_regions.py','tools/run_regions_trial.py','tools/design_contract.py']}
files.add(config)
files.update(config_inputs(configuration))
if contract:
 files.update(contract_inputs(contract))
sha = lambda f: hashlib.sha256(f.read_bytes()).hexdigest()
if a.initial_state:
 statepath = a.initial_state.resolve()
 assert statepath.is_relative_to(ROOT) and statepath.is_file(), 'Initial state must be a local file in this worktree'
 files.add(statepath)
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
 'selected_config':str(config.relative_to(ROOT)),
 'selected_frame':str(frame.relative_to(ROOT)),
 'selected_regions':str(regions.relative_to(ROOT)),
 'design_contract':contract['_binding'] if contract else None,
 'inputs_sha256':{str(f.relative_to(ROOT)):sha(f) for f in sorted(files)}}
receipt.write_text(json.dumps(record,indent=2)+'\n')
snapshot.mkdir()
for f in sorted(files):
 if 'runs' not in f.relative_to(ROOT).parts:
  dest=snapshot/f.relative_to(ROOT); dest.parent.mkdir(parents=True,exist_ok=True); shutil.copy2(f,dest)
with log.open('w') as output:
 result=subprocess.run(cmd,cwd=ROOT,stdout=output,stderr=subprocess.STDOUT)
record.update(returncode=result.returncode,finished_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),
 log_sha256=sha(log),inputs_unchanged=all((ROOT/name).is_file() and sha(ROOT/name)==h for name,h in record['inputs_sha256'].items()))
result_path.write_text(json.dumps(record,indent=2)+'\n')
print('flow_exit',result.returncode)
print('\n'.join(log.read_text().splitlines()[-30:]))
raise SystemExit(result.returncode)
