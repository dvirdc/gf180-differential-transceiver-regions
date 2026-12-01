#!/usr/bin/env python3
"""Fresh bounded DC and direction/idle tests; no parasitic/layout qualification."""
from pathlib import Path
import subprocess,json,concurrent.futures,re,argparse
from gf_analog_tools import PDK,ROOT,sha
P=Path(__file__).resolve().parent
ap=argparse.ArgumentParser(); ap.add_argument('--netlist',type=Path,default=P/'inputs/phy_reference.spice'); ap.add_argument('--output',type=Path,default=P/'build/schematic'); args=ap.parse_args()
OUT=args.output.resolve(); OUT.mkdir(parents=True,exist_ok=True)
models=PDK/'libs.tech/ngspice'; phy=args.netlist.resolve(); sw=ROOT/'analog/access-switch/tt_asw_5v0.spice'
cases=[(c,t,v,b,vh) for c in ['typical','ff','ss','fs','sf'] for t,v in [(25,3.3),(-40,3.6),(125,3.0)] for b in [0,1] for vh in [3.3,5.0]]
def run(case):
 c,t,v,b,vh=case; name=f'{c}_T{t}_V{v}_b{b}_vh{vh}'; d=OUT/name; d.mkdir(exist_ok=True)
 deck=f'''Half-duplex proposed schematic DC {name}
.include "{models}/design.ngspice"
.lib "{models}/sm141064.ngspice" {c}
.lib "{models}/sm141064.ngspice" res_{c if c in ['ff','ss'] else 'typical'}
.param sw_stat_global=0 sw_stat_mismatch=0
.temp {t}
.include "{phy}"
.include "{sw}"
vdd vdd 0 {v}
vh vh 0 {vh}
va da 0 0
vb db 0 {v}
vea ea 0 {v}
veb eb 0 0
vboost boost 0 {b*v}
xpa da boost ea ap an qa vdd 0 gf180_diff_phy
xpb db boost eb bp bn qb vdd 0 gf180_diff_phy
xsap 0 vdd vh vdd ap lp tt_asw_5v0
xsan 0 vdd vh vdd an ln tt_asw_5v0
xsbp 0 vdd vh vdd bp lp tt_asw_5v0
xsbn 0 vdd vh vdd bn ln tt_asw_5v0
cap ap 0 20p
can an 0 20p
cbp bp 0 20p
cbn bn 0 20p
rleak lp ln 1meg
cqa qa 0 5p
cqb qb 0 5p
.control
set wr_vecnames
set wr_singlescale
op
wrdata a_low.dat v(ap) v(an) v(bp) v(bn) v(qa) v(qb) i(vdd)
alter va {v}
op
wrdata a_high.dat v(ap) v(an) v(bp) v(bn) v(qa) v(qb) i(vdd)
alter vea 0
op
wrdata idle.dat v(ap) v(an) v(bp) v(bn) v(qa) v(qb) i(vdd)
alter va 0
alter vb 0
op
wrdata idle_toggle.dat v(ap) v(an) v(bp) v(bn) v(qa) v(qb) i(vdd)
alter veb {v}
op
wrdata b_low.dat v(ap) v(an) v(bp) v(bn) v(qa) v(qb) i(vdd)
alter vb {v}
op
wrdata b_high.dat v(ap) v(an) v(bp) v(bn) v(qa) v(qb) i(vdd)
quit
.endc
.end
'''
 (d/'test.spice').write_text(deck); p=subprocess.run(['ngspice','-b','test.spice'],cwd=d,text=True,capture_output=True,timeout=60); (d/'ngspice.log').write_text(p.stdout+p.stderr)
 states={}; bad=[]
 for mode in ['a_low','a_high','idle','idle_toggle','b_low','b_high']:
  f=d/(mode+'.dat')
  if not f.exists(): return dict(name=name,passed=False,error='missing '+str(f),returncode=p.returncode)
  vals=[float(x) for x in f.read_text().splitlines()[-1].split()][1:]
  ap,an,bp,bn,qa,qb,current=vals; states[mode]=dict(ap=ap,an=an,bp=bp,bn=bn,qa=qa,qb=qb,current=current)
  high=not mode.endswith('low')
  if any(z<.8*v for z in [qa,qb]) if high else any(z>.2*v for z in [qa,qb]): bad.append(mode+': logic')
  if not mode.startswith('idle'):
   if any(abs(z)<.07 or abs(z)>.35 for z in [ap-an,bp-bn]):bad.append(mode+': swing')
  if any(not .35*v<(p+n)/2<.65*v for p,n in [(ap,an),(bp,bn)]): bad.append(mode+': common mode')
 result=dict(name=name,passed=not bad,bad=bad,states=states,deck_sha256=sha(d/'test.spice'))
 return result
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool: results=list(pool.map(run,cases))
s=dict(passed=all(x['passed'] for x in results),scope='Schematic two powered endpoints with 4 shuttle access switches; DC idle, A/B low/high, disabled internal-data toggle; no mismatch or RC qualification.',cases=len(results),phy_sha256=sha(phy),results=results)
(OUT/'summary.json').write_text(json.dumps(s,indent=2)+'\n')
print(json.dumps(dict(passed=s['passed'],cases=len(results),failed=[{k:x[k] for k in ['name','bad'] if k in x} for x in results if not x['passed']]),indent=2))
raise SystemExit(0 if s['passed'] else 1)
