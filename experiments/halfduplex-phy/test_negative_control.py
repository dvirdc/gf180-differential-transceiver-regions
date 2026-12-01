#!/usr/bin/env python3
"""Regenerate the bounded open-peer negative control using current pinned paths."""
from pathlib import Path
import argparse,json,subprocess
import test_halfduplex as h
from gf_analog_tools import PDK,ROOT,sha
P=Path(__file__).resolve().parent
ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--netlist',type=Path,default=P/'evidence/pex/phy_pex.spice');args=ap.parse_args()
source=args.netlist.resolve();pins=h.parse_top(source,'phy_pex');before=sha(source)
out=P/'build/negative-reproduced';out.mkdir(parents=True,exist_ok=True)
(source_copy:=out/'input.spice').write_bytes(source.read_bytes())
(out/'executed_test_script.py').write_bytes(Path(h.__file__).read_bytes())
deck=h.header('EXPECTED_OPEN_PEER_FAILURE','typical',25,source_copy,ROOT/'analog/access-switch/tt_asw_5v0.spice',PDK/'libs.tech/ngspice')
deck+='vdda vdda 0 3.3\nvddb vddb 0 3.3\nvh vh 0 3.3\n'
deck+='\n'.join(f'v{n} {n} 0 {value}' for n,value in h.stimuli(3.3,0).items())+'\n'
network=h.network(pins,'phy_pex','two-peer');lines=network.splitlines();removed=[x for x in lines if x.startswith(('xsbp ','xsbn '))];assert len(removed)==2
network='\n'.join('* EXPECTED OPEN PEER: '+x if x in removed else x for x in lines)
deck+=network+f'\n.control\nset wr_vecnames\nset wr_singlescale\ntran 50n {h.STOP:.12g}\nwrdata wave.dat '+ ' '.join(h.SIGNALS)+'\nquit\n.endc\n.end\n'
(out/'test.spice').write_text(deck)
p=subprocess.run(['ngspice','-b','test.spice'],cwd=out,text=True,capture_output=True,timeout=300);(out/'ngspice.log').write_text(p.stdout+p.stderr);assert p.returncode==0
r=h.result_analysis(h.decode(out/'wave.dat'),3.3);samples=r.pop('samples');(out/'samples.json').write_text(json.dumps(samples,indent=2)+'\n')
local=[x for x in samples if x['path']=='local_analog_echo'];remote=[x for x in samples if x['path']=='remote']
assert r['passed'] is False and len(local)==60 and all(x['passed'] for x in local) and len(remote)==60 and all(not x['passed'] for x in remote)
assert sha(source)==before
r.update(expected_negative_control=True,negative_control_passed=True,source_pex_sha256=before,local_echo_passing=60,remote_expected_failures=60,input_unchanged=True,
 files_sha256={n:sha(out/n) for n in ['input.spice','executed_test_script.py','test.spice','ngspice.log','samples.json']},wave_sha256=sha(out/'wave.dat'))
(out/'summary.json').write_text(json.dumps(r,indent=2)+'\n')
print(json.dumps({k:r[k] for k in ['passed','expected_negative_control','negative_control_passed','local_echo_passing','remote_expected_failures']},indent=2))
