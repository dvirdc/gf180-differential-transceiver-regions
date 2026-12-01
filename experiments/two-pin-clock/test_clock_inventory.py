#!/usr/bin/env python3
"""Regression/negative tests against the unchanged archived four-pin netlists.

This validates the audit machinery; it does not qualify the new two-pin design.
No repository input is modified.
"""
from pathlib import Path
from collections import Counter
import argparse
import copy
import json
import re
import tempfile
from clock_common import ROOT,PREFIX,parse_native_netlist,clock_inventory,sha,save


def run(out):
    mapped=ROOT/'verification/regions-1x2/implementation/synthesis.nl.v'
    final=ROOT/'verification/regions-1x2/implementation/routed.pnl.v'
    top='tt_um_dvirdc_gf180_diff8';macro='gf180_diff_phy'
    cells,canonical=parse_native_netlist(mapped,top,macro)
    ffs={n:c for n,c in cells.items() if '__dff' in c['type']}
    gates={n:c for n,c in cells.items() if '__icgtp_' in c['type']}
    high={c['pins']['Z'] for c in cells.values() if re.fullmatch(re.escape(PREFIX)+r'tieh(?:_\d+)?',c['type'])}
    gate_map={n:{'enable_constant':1 if c['pins']['E'] in high else None,
                'consumers':[{'instance':f,'q_net':v['pins']['Q'],'type':v['type']} for f,v in ffs.items() if v['pins']['CLK']==c['pins']['Q']]}
                for n,c in gates.items()}
    always='balanced_always_icg';direct=[x['q_net'] for x in gate_map[always]['consumers']]
    contract={'_binding':{'path':'test-fixture-only','sha256':'fixture'},'top':top,'macro':{'cell':macro},
              'expected_mapping':{'flip_flops':598,'functional_clock_gates':15,'balanced_direct_flip_flops':317,'total_clock_gates':16},
              'state_regions':{c['pins']['Q']:'fixture' for c in ffs.values()},'balanced_direct_state_qnets':direct}
    ownership={'design_contract':contract['_binding'],'clock_inventory':{'always_gate':always,'gates':gate_map}}
    inventory=clock_inventory(final,contract,ownership)
    assert inventory['flip_flops']==598 and inventory['clock_gates']==16 and inventory['always_gate_fanout']==317
    tests={'archived_real_routed_inventory':True}
    def rejects(label,fn):
        try:fn()
        except (ValueError,KeyError):tests[label]=True
        else:raise AssertionError('Mutation incorrectly accepted: '+label)
    c=copy.deepcopy(contract);c['expected_mapping']['flip_flops']+=1
    rejects('rejects_wrong_ff_count',lambda:clock_inventory(final,c,ownership))
    c=copy.deepcopy(contract);c['balanced_direct_state_qnets'][0]='not_a_state_net'
    rejects('rejects_wrong_balanced_membership',lambda:clock_inventory(final,c,ownership))
    o=copy.deepcopy(ownership); first=next(n for n in gates if n!=always);o['clock_inventory']['gates'][first]['enable_constant']=1
    rejects('rejects_changed_enable_classification',lambda:clock_inventory(final,contract,o))
    source=final.read_text();physical,_=parse_native_netlist(final,top,macro)
    te=physical[always]['pins']['TE'];e=physical[always]['pins']['E']
    with tempfile.TemporaryDirectory(prefix='two-pin-clock-negative-') as td:
        p=Path(td)/'broken.v'
        # Restrict each mutation to one actual ICG body; native ties elsewhere stay intact.
        pattern=re.compile(r'('+re.escape(PREFIX)+r'icgtp_\d+\s+'+re.escape(always)+r'\s*\()(.*?)(\);)',re.S)
        assert len(pattern.findall(source))==1
        bad=pattern.sub(lambda m:m[1]+re.sub(r'\.TE\s*\([^)]*\)', '.TE('+e+')',m[2])+m[3],source)
        p.write_text(bad);rejects('rejects_TE_tied_high',lambda:clock_inventory(p,contract,ownership))
        bad=pattern.sub(lambda m:m[1]+re.sub(r'\.E\s*\([^)]*\)', '.E('+te+')',m[2])+m[3],source)
        p.write_text(bad);rejects('rejects_balancing_E_tied_low',lambda:clock_inventory(p,contract,ownership))
        ff=next(n for n,c in physical.items() if '__dff' in c['type'])
        pat=re.compile(r'('+re.escape(physical[ff]['type'])+r'\s+'+re.escape(ff)+r'\s*\()(.*?)(\);)',re.S)
        bad=pat.sub(lambda m:m[1]+re.sub(r'\.CLK\s*\([^)]*\)', '.CLK(clk)',m[2])+m[3],source)
        p.write_text(bad);rejects('rejects_FF_bypassing_ICG',lambda:clock_inventory(p,contract,ownership))
    result={'scope':'Audit machinery regression/negative tests using archived four-pin evidence only; no new candidate qualification',
            'tests':tests,'tests_passed':len(tests),'inputs_sha256':{str(p):sha(p) for p in (mapped,final,Path(__file__),Path(__file__).with_name('clock_common.py'))}}
    if out:
        out.parent.mkdir(parents=True,exist_ok=True);save(out,result)
    print(json.dumps(result,indent=2))

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path);a=p.parse_args();run(a.out)
