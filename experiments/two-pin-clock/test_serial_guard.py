#!/usr/bin/env python3
"""Positive/negative serial-origin and reset-model guard tests, not signoff."""
from pathlib import Path
import copy,json
from clock_common import ROOT,load,registered_serial_origin,reset_inventory,sha,save

def main():
    path=ROOT/'physical/design-evidence-2pin/repair-family-proof/catalogue.json';cat=load(path)
    prefix='gf180mcu_fd_sc_mcu7t5v0__'
    contract={'state_regions':{'core.phy_tx':'tx'},'macro':{'cell':'gf180_diff_phy','instance_name':'phy','pins':{'din':'input','dout':'output'}}}
    cells={'serial_ff':{'type':prefix+'dffrnq_1','pins':{'Q':'core.phy_tx','D':'data','CLK':'gclk','RN':'reset'}},
           'buffer':{'type':prefix+'buf_2','pins':{'I':'core.phy_tx','Z':'serial_fanout'}},
           'phy':{'type':'gf180_diff_phy','pins':{'din':'serial_fanout','dout':'rx'}}}
    canonical=lambda n:'serial_fanout' if n=='uo_out[6]' else n
    proof=registered_serial_origin(cells,canonical,contract,cat);assert proof['proved']
    tests={'registered_FF_plus_positive_buffer':True}
    def rejects(name,c):
        try:registered_serial_origin(c,canonical,contract,cat)
        except ValueError:tests[name]=True
        else:raise AssertionError('Invalid serial origin accepted: '+name)
    for name,master in [('busy_decode',prefix+'and2_1'),('tristate',prefix+'bufz_1'),('inversion',prefix+'inv_1')]:
        c=copy.deepcopy(cells);c['buffer']['type']=master;rejects('rejects_'+name,c)
    c=copy.deepcopy(cells);c['other']=copy.deepcopy(c['serial_ff']);rejects('rejects_multiple_FF_drivers',c)
    c=copy.deepcopy(cells);c['other']={'type':prefix+'buf_1','pins':{'I':'other','Z':'serial_fanout'}};rejects('rejects_multiple_buffer_drivers',c)
    # Actual pinned preset and clear FFs both carry native recovery/removal arcs.
    resets=reset_inventory({'clear_ff':{'type':prefix+'dffrnq_1','pins':{'Q':'core.rx.shift[0]','RN':'rxreset'}},
                            'preset_ff':{'type':prefix+'dffsnq_1','pins':{'Q':'core.rx.rx_meta','SETN':'rxreset'}}},cat)
    assert len(resets)==2 and all(r['dynamic_RX_reset'] and r['has_recovery'] and r['has_removal'] for r in resets.values())
    tests['actual_native_clear_and_preset_recovery_removal_models']=True
    result={'scope':'Guard tests only; not routed candidate qualification','tests':tests,'tests_passed':len(tests),
            'inputs_sha256':{str(p):sha(p) for p in [path,Path(__file__),Path(__file__).with_name('clock_common.py')]}}
    out=ROOT/'build/two-pin-clock-helper-tests/serial.json';out.parent.mkdir(parents=True,exist_ok=True);save(out,result);print(json.dumps(result,indent=2))
if __name__=='__main__':main()
