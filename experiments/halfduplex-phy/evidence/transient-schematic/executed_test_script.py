#!/usr/bin/env python3
"""Reproducible two-endpoint half-duplex analog tests with explicit assumptions.

Examples (run from repository root):
 python3 experiments/halfduplex-phy/test_halfduplex.py --limit 1
 python3 experiments/halfduplex-phy/test_halfduplex.py --offset-mv 0,-10,10,-20,20
 python3 experiments/halfduplex-phy/test_halfduplex.py --netlist path/to/pex.spice --top gf180_diff_phy --label pex

Nonzero offsets modify only a generated copy of a recognizable schematic's two
receiver input gates. They are deterministic input-referred sensitivity probes,
NOT statistical mismatch, Monte Carlo, or a silicon offset guarantee. Arbitrary
PEX cannot be used for offset injection; run its exact netlist with offset zero.
"""
from pathlib import Path
import argparse, bisect, concurrent.futures, json, re, subprocess
from gf_analog_tools import PDK, PDK_REVISION, ROOT, sha

HERE = Path(__file__).resolve().parent
BIT = 10e-6
EDGE = 10e-9
STOP = 900e-6
NODES = ['da', 'db', 'ea', 'eb', 'ba', 'bb', 'ap', 'an', 'bp', 'bn', 'qa', 'qb', 'lp', 'ln']
SIGNALS = [f'v({n})' for n in NODES] + ['i(vdda)', 'i(vddb)', 'i(vh)']
IDX = {n: i+1 for i, n in enumerate(NODES)}
RANGES = [(20e-6, 360e-6, 'a'), (400e-6, 740e-6, 'b')]
FRAMES = [('a', 40e-6, [0xa5, 0x00, 0xff]), ('b', 420e-6, [0x5a, 0xff, 0x00])]


def parse_top(path, top):
    joined = re.sub(r'\n\s*\+\s*', ' ', path.read_text())
    rows = [s.split() for s in joined.splitlines() if s.strip().lower().startswith('.subckt ')]
    matches = [r for r in rows if r[1].lower() == top.lower()]
    if len(matches) != 1:
        raise ValueError(f'Expected one .subckt {top}; got {[r[1] for r in rows]}')
    ports = matches[0][2:]
    expected = {'din', 'boost', 'tx_en', 'busp', 'busn', 'dout', 'vdpwr', 'vgnd'}
    if {p.lower() for p in ports} != expected or len(ports) != len(expected):
        raise ValueError(f'Unexpected pin map: {ports}; expected {sorted(expected)}')
    return ports


def offset_copy(source, dest, top, offset_mv):
    """Apply a differential voltage shift at ONLY the two RX input gates."""
    lines = source.read_text().splitlines()
    active = False
    found = set()
    result = []
    for line in lines:
        fields = line.split()
        if fields and fields[0].lower() == '.subckt':
            active = fields[1].lower() == top.lower()
        if active and len(fields) >= 6 and fields[0].lower().startswith('x'):
            gate, model = fields[2].lower(), fields[5].lower()
            if gate in {'busp', 'busn'} and model in {'nfet_03v3', 'nmos_3p3'}:
                if gate in found:
                    raise ValueError(f'Ambiguous receiver gate {gate}; use recognizable schematic only')
                found.add(gate)
                fields[2] = 'sensitivity_' + gate
                line = ' '.join(fields)
        if active and fields and fields[0].lower() == '.ends':
            result += [
                f'* Deterministic RX differential offset {offset_mv}mV; not device mismatch.',
                f'v_sensitivity_p sensitivity_busp busp {offset_mv/2000:.12g}',
                f'v_sensitivity_n sensitivity_busn busn {-offset_mv/2000:.12g}',
            ]
            active = False
        result.append(line)
    if found != {'busp', 'busn'}:
        raise ValueError(f'Offset injection requires identifiable schematic RX gates; found {found}')
    dest.write_text('\n'.join(result) + '\n')


def bits_for(values):
    return [b for value in values for b in [0] + [(value >> i) & 1 for i in range(8)] + [1]]


def pwl(initial, events, supply):
    previous = initial
    points = [(0, initial*supply)]
    for time, value in sorted(events):
        points.extend([(time, previous*supply), (time+EDGE, value*supply)])
        previous = value
    points.append((STOP, previous*supply))
    return 'PWL(' + ' '.join(f'{t:.12g} {v:.12g}' for t, v in points) + ')'


def stimuli(supply, boost):
    values = {}
    for endpoint in ['a', 'b']:
        _, start, data = next(f for f in FRAMES if f[0] == endpoint)
        frame_bits = bits_for(data)
        events = [(start+k*BIT, value) for k, value in enumerate(frame_bits)]
        # Both TX disconnects are OFF during these deliberate internal toggles.
        events += [(760e-6, 0 if endpoint == 'a' else 1),
                   (780e-6, 1 if endpoint == 'a' else 0),
                   (800e-6, 0), (820e-6, 1), (840e-6, 0), (860e-6, 1)]
        values['d'+endpoint] = pwl(1, events, supply)
        on, off, _ = next(x for x in RANGES if x[2] == endpoint)
        values['e'+endpoint] = pwl(0, [(on, 1), (off, 0)], supply)
        values['b'+endpoint] = pwl(boost, [(770e-6, 1-boost), (790e-6, boost),
                                          (810e-6, 1-boost), (830e-6, boost),
                                          (850e-6, 1-boost), (870e-6, boost)], supply)
    return values


def instance(endpoint, pins, top):
    m = {'din':'d'+endpoint, 'boost':'b'+endpoint, 'tx_en':'e'+endpoint,
         'busp':endpoint+'p', 'busn':endpoint+'n', 'dout':'q'+endpoint,
         'vdpwr':'vdd'+endpoint, 'vgnd':'0'}
    return 'xp'+endpoint+' '+' '.join(m[p.lower()] for p in pins)+' '+top


def header(name, corner, temp, netlist, sw, models):
    return f'''Half-duplex transient verification {name}
.option seed=123
.include "{models}/design.ngspice"
.lib "{models}/sm141064.ngspice" {corner}
.lib "{models}/sm141064.ngspice" res_{corner if corner in ['ff','ss'] else 'typical'}
.param sw_stat_global=0 sw_stat_mismatch=0
.temp {temp}
.include "{netlist}"
.include "{sw}"
'''


def network(pins, top, topology='two-peer'):
    if topology == 'selfecho':
        return instance('a', pins, top) + '''
* One real PHY only; its two access switches load the externally accessible pair.
xsap 0 vdda vh vdda ap lp tt_asw_5v0
xsan 0 vdda vh vdda an ln tt_asw_5v0
* External carrier load, after the two access switches.
cap lp 0 20p
can ln 0 20p
rleak lp ln 1meg
cqa qa 0 5p
'''
    return '\n'.join([instance('a', pins, top), instance('b', pins, top)]) + '''
* Four transistor-extracted shuttle switches. No access-switch RC extraction.
xsap 0 vdda vh vdda ap lp tt_asw_5v0
xsan 0 vdda vh vdda an ln tt_asw_5v0
xsbp 0 vddb vh vddb bp lp tt_asw_5v0
xsbn 0 vddb vh vddb bn ln tt_asw_5v0
cap ap 0 20p
can an 0 20p
cbp bp 0 20p
cbn bn 0 20p
rleak lp ln 1meg
cqa qa 0 5p
cqb qb 0 5p
'''


def decode(path):
    lines = path.read_text().splitlines()
    return [[float(x) for x in line.split()] for line in lines[1:] if line.strip()]


def result_analysis(rows, supply, topology="two-peer", index=None):
    idx = index if index is not None else IDX
    endpoints = ["a"] if topology == "selfecho" else ["a", "b"]
    frames = [f for f in FRAMES if f[0] in endpoints]
    ranges = [r for r in RANGES if r[2] in endpoints]
    times = [r[0] for r in rows]
    def at(t):
        return rows[min(bisect.bisect_left(times, t), len(rows)-1)]
    def interval(lo, hi):
        return rows[bisect.bisect_left(times, lo):bisect.bisect_right(times, hi)]
    def high(row, node):
        return row[idx[node]] >= .8*supply
    def logic(row, node, bit):
        return high(row, node) if bit else row[idx[node]] <= .2*supply
    def differential(row, endpoint):
        return row[idx[endpoint+'p']] - row[idx[endpoint+'n']]
    errors, samples, swings = [], [], []
    cm = [(r[idx[e+'p']]+r[idx[e+'n']])/2 for r in rows for e in endpoints]
    if min(cm) <= .35*supply or max(cm) >= .65*supply:
        errors.append('common mode outside 0.35..0.65 of VDD')
    if len(endpoints) == 2 and any(r[idx['ea']] > .2*supply and r[idx['eb']] > .2*supply for r in rows):
        errors.append('TX enable overlap')
    for sender, start, values in frames:
        for i, bit in enumerate(bits_for(values)):
            r = at(start+(i+.5)*BIT)
            for receiver in endpoints:
                swing = differential(r, receiver)
                ok = logic(r, 'q'+receiver, bit) and .07 <= abs(swing) <= .35 and (swing > 0) == bool(bit)
                samples.append({'sender':sender, 'receiver':receiver, 'path':'local_analog_echo' if sender==receiver else 'remote',
                                'bit_index':i, 'expected':bit, 'sample_time_s':r[0],
                                'output_V':r[idx['q'+receiver]], 'differential_V':swing, 'passed':ok})
                swings.append(abs(swing))
                if not ok:
                    errors.append(f'{sender}->{receiver} bit {i}: logic/swing')
    # Transmit pre/post guards must already be electrically valid idle-high.
    for on, off, sender in ranges:
        for t in [on+BIT, off-BIT]:
            r = at(t)
            if any(not high(r,'q'+e) or not .07 <= differential(r,e) <= .35 for e in endpoints):
                errors.append(f'{sender}: active guard not settled')
    idle_windows = [(2e-6, 19e-6), (380e-6,STOP)] if topology == 'selfecho' else [(2e-6,19e-6),(380e-6,399e-6),(760e-6,STOP)]
    idle = [r for lo, hi in idle_windows for r in interval(lo,hi)]
    if any(not high(r,'q'+e) for r in idle for e in endpoints):
        errors.append('disabled/settled idle receiver not continuously logic 1')
    if any(differential(r,e) <= 0 for r in idle for e in endpoints):
        errors.append('disabled/settled idle differential polarity lost')
    # Measure time to stay within 2mV/2% of settled differential, 2mV CM,
    # and valid output-high, through the rest of each direction guard.
    settling = []
    for on, off, sender in ranges:
        for label, time in [('enable',on), ('disable',off)]:
            end = time + 19e-6
            target = at(end)
            window = interval(time+EDGE, end)
            bad = []
            for r in window:
                ok = True
                for e in endpoints:
                    delta = differential(target,e)
                    cmref = (target[idx[e+'p']]+target[idx[e+'n']])/2
                    cmnow = (r[idx[e+'p']]+r[idx[e+'n']])/2
                    ok &= (abs(differential(r,e)-delta) <= max(.002,abs(delta)*.02)
                           and abs(cmnow-cmref) <= .002 and high(r,'q'+e))
                if not ok:
                    bad.append(r[0])
            settle = (max(bad)-time if bad else EDGE)
            # Require at least the final half of the 2-bit guard settled.
            passed = bool(window) and settle <= BIT
            if not passed:
                errors.append(f'{sender} {label}: settling exceeded one bit')
            settling.append({'endpoint':sender,'event':label,'event_s':time,
                             'last_out_of_tolerance_after_event_s':settle,
                             'observation_end_after_event_s':19e-6,'passed':passed})
    isolation = interval(760e-6,STOP)
    reference = at(755e-6)
    return {'passed':not errors,'errors':errors,'checked_bit_decisions':len(samples),
            'local_echo_bit_decisions':sum(x['path']=='local_analog_echo' for x in samples),
            'remote_bit_decisions':sum(x['path']=='remote' for x in samples),
            'active_differential_min_V':min(swings),'active_differential_max_V':max(swings),
            'common_mode_min_V':min(cm),'common_mode_max_V':max(cm),
            'idle_differential_min_V':min(differential(r,e) for r in idle for e in endpoints),
            'disabled_toggle_max_diff_change_V':max(abs(differential(r,e)-differential(reference,e)) for r in isolation for e in endpoints),
            'disabled_toggle_min_output_V':min(r[idx['q'+e]] for r in isolation for e in endpoints),
            'max_total_core_current_A':max(-r[-3]-r[-2] for r in rows),
            'settling':settling,'samples':samples}


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--netlist',type=Path,default=HERE/'inputs/phy_reference.spice')
    ap.add_argument('--top',default='gf180_diff_phy')
    ap.add_argument('--label',default='schematic')
    ap.add_argument('--topology',choices=['two-peer','selfecho'],default='two-peer')
    ap.add_argument('--offset-mv',default='0',help='comma-separated deterministic receiver offsets; schematic only')
    ap.add_argument('--limit',type=int,default=0,help='smoke subset of PVT matrix; never reported as complete')
    ap.add_argument('--jobs',type=int,default=4)
    ap.add_argument('--power-off-probe',action='store_true',help='additional typical DC observation, not qualification')
    args = ap.parse_args()
    if not re.fullmatch(r'[A-Za-z0-9_-]+',args.label):
        ap.error('label must contain letters/digits/hyphens/underscores')
    source = args.netlist.resolve(); pins = parse_top(source,args.top)
    offsets = list(dict.fromkeys(float(v) for v in args.offset_mv.split(',')))
    out = HERE/'build'/('transient-'+args.label); out.mkdir(parents=True,exist_ok=True)
    source_hash = sha(source)
    script_snapshot = out/'executed_test_script.py'
    script_snapshot.write_bytes(Path(__file__).read_bytes())
    script_hash = sha(script_snapshot)
    # Snapshot input prevents concurrent caller edits from changing cases in flight.
    nominal = out/'input.spice'; nominal.write_bytes(source.read_bytes())
    netlists = {0.0:nominal}
    for offset in offsets:
        if offset:
            dest = out/f'input_offset_{offset:+g}mV.spice'
            offset_copy(nominal,dest,args.top,offset); netlists[offset] = dest
    models = PDK/'libs.tech/ngspice'; sw = ROOT/'analog/access-switch/tt_asw_5v0.spice'
    sw_hash = sha(sw)
    cases = [(c,t,v,b,vh) for c in ['typical','ff','ss','fs','sf']
             for t,v in [(25,3.3),(-40,3.6),(125,3.0)] for b in [0,1] for vh in [3.3,5.0]]
    if args.limit: cases = cases[:args.limit]
    jobs = [(*case,offset) for offset in offsets for case in cases]
    def run(case):
        c,t,v,b,vh,offset = case
        name = f'{c}_T{t}_V{v}_b{b}_vh{vh}_offset{offset:+g}mV'
        d = out/name; d.mkdir(exist_ok=True)
        stim = stimuli(v,b)
        names = NODES if args.topology == 'two-peer' else ['da','ea','ba','ap','an','qa','lp','ln']
        signals = [f'v({n})' for n in names] + ['i(vdda)','i(vddb)','i(vh)']
        index = {n:i+1 for i,n in enumerate(names)}
        deck = header(name,c,t,netlists[offset],sw,models)
        deck += f'vdda vdda 0 {v}\nvddb vddb 0 {v}\nvh vh 0 {vh}\n'
        deck += '\n'.join(f'v{n} {n} 0 {pwl}' for n,pwl in stim.items() if args.topology == 'two-peer' or n.endswith('a')) + '\n'
        deck += network(pins,args.top,args.topology)
        deck += f'''.control
set wr_vecnames
set wr_singlescale
tran 50n {STOP:.12g}
wrdata wave.dat {' '.join(signals)}
quit
.endc
.end
'''
        (d/'test.spice').write_text(deck)
        result = {'name':name,'corner':c,'temperature_C':t,'supply_V':v,'boost':b,
                  'switch_VAPWR_V':vh,'receiver_offset_mV':offset,'deck_sha256':sha(d/'test.spice')}
        try:
            p = subprocess.run(['ngspice','-b','test.spice'],cwd=d,text=True,capture_output=True,timeout=300)
            (d/'ngspice.log').write_text(p.stdout+p.stderr)
            result['log_sha256'] = sha(d/'ngspice.log')
            if p.returncode or not (d/'wave.dat').exists():
                raise RuntimeError(f'ngspice failed with code {p.returncode}')
            rows = decode(d/'wave.dat')
            if not rows or rows[-1][0] < STOP-1e-12 or any(len(r)!=len(signals)+1 for r in rows):
                raise RuntimeError('incomplete or malformed waveform')
            result.update(result_analysis(rows,v,args.topology,index))
            samples = result.pop('samples')
            (d/'samples.json').write_text(json.dumps(samples,indent=2)+'\n')
            result.update(samples_sha256=sha(d/'samples.json'),wave_sha256=sha(d/'wave.dat'))
        except Exception as exc:
            result.update(passed=False,error=str(exc))
        (d/'result.json').write_text(json.dumps(result,indent=2)+'\n')
        print(name, 'PASS' if result['passed'] else 'FAIL',result.get('errors',result.get('error','')),flush=True)
        return result
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        results = list(pool.map(run,jobs))
    groups = [{'receiver_offset_mV':o,'passed':all(r['passed'] for r in results if r['receiver_offset_mV']==o),
               'cases':sum(r['receiver_offset_mV']==o for r in results)} for o in offsets]
    same_inputs = sha(source)==source_hash and sha(sw)==sw_hash
    summary = {'passed':all(r['passed'] for r in results) and same_inputs,'complete_60_case_PVT_per_offset':len(cases)==60,
               'scope':('One powered PHY, standalone local analog self-echo, two shuttle switches, external20pF/leg and1MΩ differential load; idle/disabled-toggle checks.' if args.topology == 'selfecho' else 'Two powered PHY endpoints; local analog self-echo and remote A/B frames through four exact transistor-extracted shuttle switches; explicit idle/turnaround/disabled-toggle checks.'),
               'netlist':str(source),'netlist_sha256':source_hash,'top':args.top,'parsed_pins':pins,
               'input_unchanged_during_run':same_inputs,'test_script_sha256':script_hash,'executed_test_script':str(script_snapshot),'topology':args.topology,
               'pdk_revision':PDK_REVISION,'model_sha256':{p.name:sha(p) for p in models.glob('*.ngspice')},
               'switch_spice_sha256':sw_hash,'cases':len(results),'offset_groups':groups,
               'checked_bit_decisions':sum(r.get('checked_bit_decisions',0) for r in results),
               'assumptions':{'baud':100000,'TX_enable_pre_post_guard_bits':2,'between_enable_windows_idle_bits':4,
                              'RX_capacitance_pF_per_leg_per_endpoint':20,'external_differential_leakage_ohm':1000000,
                              'dout_capacitance_pF_per_endpoint':5,'digital_input_edge_ns':10,
                              'both_endpoint_VDD_equal':True,'switch_VDPWR_and_ctrl_track_local_core':True,
                              'active_diff_bounds_V':[.07,.35],'CM_bounds_fraction_VDD':[.35,.65],
                              'logic_low_high_fraction_VDD':[.2,.8],'sample_phase_of_bit':.5,
                              'settling_tolerance':'max(2mV,2% of settled differential),2mV CM,valid output-high; last error within first guard bit'},
               'limitations':['Deterministic receiver voltage offsets are sensitivity probes, not statistical device mismatch or Monte Carlo qualification.',
                              'Three paired temperature/supply points, not a full Cartesian voltage/temperature sweep.',
                              'No complete integrated-chip switching, package inductance, board parasitic validation, or post-fill extraction.',
                              'Access-switch transistor netlist has no RC extraction or independent switch LVS claim.',
                              'Stimulus controls enforce half-duplex ownership; this is not a verification of the RTL direction controller.'],
               'results':results}
    if args.power_off_probe:
        summary['power_off_probe'] = power_off_probe(out,nominal,pins,args.top,sw,models)
    (out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
    print(json.dumps({k:summary[k] for k in ['passed','complete_60_case_PVT_per_offset','cases','checked_bit_decisions','offset_groups']},indent=2))
    return 0 if summary['passed'] else 1


def power_off_probe(out,netlist,pins,top,sw,models):
    """Observe a supply-clamped, unpowered B. Do not fold into powered-link pass."""
    d = out/'power_off_peer'; d.mkdir(exist_ok=True)
    deck = header('UNPOWERED_PEER_OBSERVATION','typical',25,netlist,sw,models)
    deck += '''vdda vdda 0 3.3
vddb vddb 0 0
vh vh 0 5
vda da 0 1
vdb db 0 0
vea ea 0 0
veb eb 0 0
vba ba 0 0
vbb bb 0 0
'''
    deck += network(pins,top)
    deck += '''.control
set wr_vecnames
set wr_singlescale
op
wrdata idle.dat v(ap) v(an) v(bp) v(bn) v(qa) v(qb) i(vdda) i(vddb) i(vh)
alter vea 3.3
alter vda 3.3
op
wrdata active_high.dat v(ap) v(an) v(bp) v(bn) v(qa) v(qb) i(vdda) i(vddb) i(vh)
alter vda 0
op
wrdata active_low.dat v(ap) v(an) v(bp) v(bn) v(qa) v(qb) i(vdda) i(vddb) i(vh)
quit
.endc
.end
'''
    (d/'test.spice').write_text(deck)
    p = subprocess.run(['ngspice','-b','test.spice'],cwd=d,text=True,capture_output=True,timeout=120)
    (d/'ngspice.log').write_text(p.stdout+p.stderr)
    states = {}
    for state in ['idle','active_high','active_low']:
        f = d/(state+'.dat')
        if not f.exists():
            return {'completed':False,'error':f'missing {state}','returncode':p.returncode}
        vals = decode(f)[-1][1:]
        states[state] = dict(zip(['ap','an','bp','bn','qa','qb','i_vdda_A','i_vddb_A','i_vh_A'],vals))
    return {'completed':p.returncode==0,'scope':'Typical25C; A3.3V; B ideal supply clamped0V, switch control/VDPWR0V,VAPWR5V. Descriptive DC probe only; B access switches therefore disabled.',
            'power_off_tolerance_qualified':False,'states':states,'deck_sha256':sha(d/'test.spice'),'log_sha256':sha(d/'ngspice.log')}


if __name__ == '__main__':
    raise SystemExit(main())
