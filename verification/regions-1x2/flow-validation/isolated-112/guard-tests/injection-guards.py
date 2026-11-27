from pathlib import Path
import json,sys,hashlib
sys.path.insert(0,'/work/tools')
from gf180_regions_flow import GF180RegionsClassic,_RegionLegalizationMixin,PRE_GRT_ANTENNA_UPSTREAM_SHA256
from gf180_balanced_clockgate_flow import GF180BalancedClockgateClassic
from librelane.common import get_script_dir
out=Path('/work/build/pregrt-antenna-guard-tests-112')
original=next(x for x in GF180BalancedClockgateClassic.Steps if x.id=='OpenROAD.RepairAntennas')
wrapped=next(x for x in GF180RegionsClassic.Steps if x.id=='OpenROAD.RepairAntennas')
assert wrapped.Steps[1] is original.Steps[1]
assert issubclass(wrapped.Steps[0],_RegionLegalizationMixin)
assert not issubclass(wrapped.Steps[1],_RegionLegalizationMixin)
upstream=Path(get_script_dir())/'openroad/antenna_repair.tcl'
class FakeBase:
 def get_script_path(self):return str(self.upstream)
class Test(_RegionLegalizationMixin,FakeBase):
 id='OpenROAD.DiodeInsertion';config={}
x=Test();x.upstream=upstream;x.step_dir=out/'valid-call';x.step_dir.mkdir()
target=Path(x.get_script_path());body=target.read_text();assert body.count('log_cmd functional_pre_grt_repair_antennas {*}$arg_list')==1
assert body.endswith(upstream.read_text().replace('log_cmd repair_antennas {*}$arg_list','log_cmd functional_pre_grt_repair_antennas {*}$arg_list'))
x.upstream=out/'changed-upstream.tcl';x.upstream.write_text(upstream.read_text()+'\n# changed upstream\n')
try:x.get_script_path()
except RuntimeError as e:assert str(e)=='Pinned pre-GRT antenna script changed'
else:raise AssertionError('Changed upstream accepted')
report={'passed':True,'nested_diode_only_wrapped':True,'native_checker_class_unchanged':True,'all_native_arguments_and_postcall_path_preserved':True,'changed_upstream_rejected':True,'pinned_tcl_sha256':PRE_GRT_ANTENNA_UPSTREAM_SHA256,'flow_sha256':hashlib.sha256(Path('/work/tools/gf180_regions_flow.py').read_bytes()).hexdigest()}
(out/'injection-guards.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
