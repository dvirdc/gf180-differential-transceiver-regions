#!/usr/bin/env python3
"""Supplemental PEX probe:100ns DIN-low plateau coincident with TX enable.

This does not change or extend the mandatory120PEX/300offset matrix. Receiver
clock-phase probes identify possible false-start sampling, not silicon noise yield.
"""
from pathlib import Path
import bisect,concurrent.futures,json,subprocess
import test_halfduplex as h
from gf_analog_tools import PDK,ROOT,sha
P=Path(__file__).resolve().parent;OUT=P/'build/enable-glitch';OUT.mkdir(parents=True,exist_ok=True)
SRC=P/'evidence/pex/phy_pex.spice';before=sha(SRC);NET=OUT/'input.spice';NET.write_bytes(SRC.read_bytes());pins=h.parse_top(NET,'phy_pex')
(OUT/'executed_test_script.py').write_bytes(Path(__file__).read_bytes());(OUT/'used_test_halfduplex.py').write_bytes(Path(h.__file__).read_bytes())
models=PDK/'libs.tech/ngspice';sw=ROOT/'analog/access-switch/tt_asw_5v0.spice';cases=[(c,t,v,b,vh) for c,t,v in [('typical',25,3.3),('ff',-40,3.6),('ss',125,3.0)] for b in [0,1] for vh in [3.3,5.0]]
def run(case):
 c,t,v,b,vh=case;name=f'{c}_T{t}_V{v}_b{b}_vh{vh}';out=OUT/name;out.mkdir(exist_ok=True)
 deck=h.header('100ns_ENABLE_DIN_HAZARD_'+name,c,t,NET,sw,models)
 deck+=f'''vdda vdda 0 {v}
vddb vddb 0 {v}
vh vh 0 {vh}
vda da 0 PWL(0 {v} 20u {v} 20.01u 0 20.11u 0 20.12u {v} 50u {v})
vdb db 0 {v}
vea ea 0 PWL(0 0 20u 0 20.01u {v} 50u {v})
veb eb 0 0
vba ba 0 {b*v}
vbb bb 0 {b*v}
'''+h.network(pins,'phy_pex','two-peer')+'''.control
set wr_vecnames
set wr_singlescale
tran 2n 50u
wrdata wave.dat v(ap) v(an) v(bp) v(bn) v(qa) v(qb)
quit
.endc
.end
'''
 (out/'test.spice').write_text(deck);r=subprocess.run(['ngspice','-b','test.spice'],cwd=out,text=True,capture_output=True,timeout=120);(out/'ngspice.log').write_text(r.stdout+r.stderr);assert r.returncode==0
 rows=h.decode(out/'wave.dat');assert rows[-1][0]>=50e-6-1e-12;times=[r[0] for r in rows];window=[r for r in rows if 20e-6<=r[0]<=40e-6];receivers={}
 for node,index in [('a',5),('b',6)]:
  below_half=[r[0] for r in window if r[index]<.5*v];below_high=[r[0] for r in window if r[index]<.8*v]
  possible=[]
  for phase in range(32):
   offset=phase*625e-9/32;sampled=[]
   for k in range(80):
    at=k*625e-9+offset
    if 20e-6<=at<40e-6:
     r=rows[min(bisect.bisect_left(times,at),len(rows)-1)]
     if r[index]<.5*v:sampled.append(at)
   if sampled:possible.append({'phase_of_clock':phase/32,'sampled_low_times_s':sampled})
  receivers[node]={'minimum_output_fraction_VDD':min(r[index]/v for r in window),'last_below_0p8_after_enable_s':max(below_high)-20e-6 if below_high else 0,'below_0p5_span_s':max(below_half)-min(below_half)+2e-9 if below_half else 0,'clock_phase_probes':32,'clock_phases_that_can_sample_low':possible,'no_sampled_false_start_for_any_probe':not possible,'settled_high_before_first_guard_bit':not below_high or max(below_high)<30e-6}
 result={'case':name,'source_pex_sha256':before,'receivers':receivers,'all_receivers_avoid_false_start_phase_probe':all(r['no_sampled_false_start_for_any_probe'] for r in receivers.values()),'settled_high_before_first_guard_bit':all(r['settled_high_before_first_guard_bit'] for r in receivers.values()),'files_sha256':{f:sha(out/f) for f in ['test.spice','ngspice.log']},'wave_sha256':sha(out/'wave.dat')}
 (out/'result.json').write_text(json.dumps(result,indent=2)+'\n');print(name,result['all_receivers_avoid_false_start_phase_probe'],flush=True);return result
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:results=list(pool.map(run,cases))
assert sha(SRC)==before
summary={'scope':'Separate conservative100ns low plateau with10ns edges atTXenable; two powered PEX endpoints,4shuttle switches,20pF/leg/endpoint,1M differential leakage,5pFdout.12selectedcorner/boost/switch-rail cases,not a fullPVT qualification.','cases':len(results),'source_pex_sha256':before,'test_script_sha256':sha(Path(__file__)),'helper_script_sha256':sha(Path(h.__file__)),'input_unchanged':True,'all_receivers_avoid_false_start_phase_probe':all(x['all_receivers_avoid_false_start_phase_probe'] for x in results),'all_settled_high_before_first_guard_bit':all(x['settled_high_before_first_guard_bit'] for x in results),'receiver_clock_period_s':625e-9,'clock_phases_tested':32,'receiver_sampling_assumption':'Direct threshold0.5VDD phase probes; actual UART synchronizer/reset/clock skew not co-simulated. A sampled false start causes frame_error in current UART when its center vote returns high.','results':results}
(OUT/'summary.json').write_text(json.dumps(summary,indent=2)+'\n');print(json.dumps({k:summary[k] for k in ['cases','all_receivers_avoid_false_start_phase_probe','all_settled_high_before_first_guard_bit']},indent=2))
