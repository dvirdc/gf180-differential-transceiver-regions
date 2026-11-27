from pathlib import Path
import ast,hashlib,json,sys,tempfile,shutil
root=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(root/'scripts'))
import audit_regions_candidate as audit
import package_regions_candidate as package
import package_candidate as shared
results={}
for name in ['audit_regions_candidate.py','package_regions_candidate.py']:
 ast.parse((root/'scripts'/name).read_text())
results['python_syntax']='passed'
with tempfile.TemporaryDirectory(prefix='frame-negative-',dir=root/'build') as temporary:
 fixture=Path(temporary);(fixture/'physical').mkdir()
 for frame,spec in audit.FRAMES.items():shutil.copyfile(root/spec['path'],fixture/spec['path'])
 audit.ROOT=shared.ROOT=fixture
 def selected(frame,die=None,path=None):
  return audit.selected_frame({'FP_DEF_TEMPLATE':path or '/work/'+audit.FRAMES[frame]['path'],'DIE_AREA':die or audit.FRAMES[frame]['die_um']})
 for frame in audit.FRAMES:assert selected(frame)==frame
 results['both_pinned_frames_accepted']=True
 failures=[]
 def rejects(label,fn):
  try:fn()
  except ValueError as exc:failures.append({'case':label,'reason':str(exc)})
  else:raise AssertionError('Unexpected acceptance: '+label)
 rejects('1x2 template with 2x2 dimensions',lambda:selected('1x2',audit.FRAMES['2x2']['die_um']))
 rejects('2x2 template with 1x2 dimensions',lambda:selected('2x2',audit.FRAMES['1x2']['die_um']))
 rejects('unknown frame',lambda:selected('1x2',path='/work/physical/tt_analog_3x2.def'))
 shutil.copyfile(fixture/'physical/tt_analog_1x2.def',fixture/'tt_analog_1x2.def')
 rejects('known basename outside pinned path',lambda:selected('1x2',path='/work/tt_analog_1x2.def'))
 with (fixture/'physical/tt_analog_1x2.def').open('a') as f:f.write('\n')
 rejects('changed 1x2 template bytes',lambda:selected('1x2'))
 results['negative_frame_cases']=failures
old=root.parent/'gf180-differential-transceiver-regions'
audit.ROOT=shared.ROOT=package.ROOT=old
candidate=old/'build/regions06-comp-closure/candidate';run=old/'physical/runs/regions_06'
physical,digital=package.validate(run,candidate,old/'build/rtl/summary.json',old/'build/regions-evidence/regions_06-mapped/summary.json')
assert physical==json.loads((candidate/'physical-audit/summary.json').read_text())
results['existing_2x2_full_audit_and_package_validation']='passed with exact unchanged physical summary'
results['existing_2x2_final_gds_sha256']=physical['final_gds_sha256']
results['source_sha256']={str(p.relative_to(root)):hashlib.sha256(p.read_bytes()).hexdigest() for p in [root/'scripts/audit_regions_candidate.py',root/'scripts/package_regions_candidate.py']}
out=root/'build/compact-regions-acceptance/fill-extension-regression-v2.json';out.write_text(json.dumps(results,indent=2)+'\n');print(json.dumps(results,indent=2))
