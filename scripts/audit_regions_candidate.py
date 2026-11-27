#!/usr/bin/env python3
"""Validate a completed physically partitioned GF26e 1x2 or 2x2 candidate.

All EDA checks must already exist. This script writes only CANDIDATE/physical-audit
and never claims physical qualification from placement or routing alone.
All receipts must bind this exact new implementation and its final region map.
The verified compact release and its auditors remain unchanged.
"""
from pathlib import Path
import argparse, json, math, os, re, shutil, sys
import xml.etree.ElementTree as ET
from package_candidate import (ROOT, TOP, REVISION, PRECHECK_NAMES, require,
    load, sha, one, local_path, check_hashes, validate_fill)

MACRO_GDS = '8d7696a723315a539f7b4901cae311f87cca9b35516c7dda7cf917dba3faca2b'
MACRO_LEF = '334a0c0fe722d1ff21fc40b0cbc3aa7c6436c3a4579e08634cf80b372ebfd3fb'
MACRO_PEX = 'ee74a90df3bf9bd87540dffaa534551a89b7cf249a9c2220b68f6590dcb29d05'
FRAMES = {
    '1x2': {'path':'physical/tt_analog_1x2.def',
            'sha256':'482a4daa330ae746487a5b43fd40bec12284885fd3039410308f6aa87e03756e',
            'die_um':[0,0,346.64,325.36]},
    '2x2': {'path':'physical/tt_analog_2x2.def',
            'sha256':'fd309cb25df7de3a4cef0b57f9858274663291ce6d449fd48ef1b57d129ed3ba',
            'die_um':[0,0,711.2,325.36]},
}
BASE_RTL_SHA256 = {
    'rtl/diff8_digital.v': '5c7a4656036b7c30ca5badb615a74ebcb889459cdab76033536a1aa6e16ebe0b',
    'rtl/diff8_uart_rx.v': '2519e9f6a533ec89008bae1749444dfa8936602187b313cba5368de7389c88ce',
    'rtl/diff8_uart_tx.v': '35154e34211bfba75af66cd5e097cdfc8fc19ded4716b19e8b261ad911ca10ba',
    'rtl/gf180_diff_phy_blackbox.v': '91c0f17a177e2d8f5fd1ab733152eaccf391f52212eda9e69a41b2610345a9fd',
    'rtl/tt_um_dvirdc_gf180_diff8.v': '60319e672c9e30d92d419bc5951476aa5e1b52df807fa9e456b49b8a9fc4e505',
}
TOOLCHAIN = Path(os.environ.get('GF_TOOLCHAIN', ROOT.parent / 'toolchain'))
SIGNOFF_SDC = 'd49528e219dfbf7c5df2bc54a8e482c27f2fafb297e6a31fe9258b379c6794c2'

def relative(path): return str(path.resolve().relative_to(ROOT))
def write_json(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, indent=2) + '\n')

def actual_path(value):
    def mounted(v):
        for prefix,directory in [('/pdk/',TOOLCHAIN/'pdk'),('/nix/',TOOLCHAIN/'librelane-3.1.0.dev3/rootfs/nix'),('/gf-tools/',TOOLCHAIN)]:
            if str(v).startswith(prefix): return directory/str(v)[len(prefix):]
        return local_path(str(v))
    p=mounted(Path(value))
    # OCI Nix runtime symlinks use absolute /nix targets. Resolve those through
    # the immutable host mount, rather than silently skipping their hashes.
    if str(value).startswith('/nix/'):
        for unused in range(40):
            for i in range(1,len(p.parts)+1):
                part=Path(*p.parts[:i])
                if part.is_symlink():
                    target=Path(os.readlink(part))
                    target=mounted(target) if target.is_absolute() else part.parent/target
                    p=target.joinpath(*p.parts[i:]);break
            else: return p
        raise ValueError('Too many runtime symlink traversals: '+str(value))
    return p

def bound_hashes(entries):
    require(isinstance(entries, dict) and entries, 'Missing input hashes')
    result = {}
    for name, expected in entries.items():
        p = actual_path(name)
        require(sha(p) == expected, f'Bound input changed: {name}')
        result[str(p.resolve())] = expected
    return result

def selected_frame(config):
    """Accept only pinned official frames with exact dimensions and bytes."""
    frame_path = actual_path(config['FP_DEF_TEMPLATE']).resolve()
    matches = [name for name,spec in FRAMES.items()
               if frame_path == (ROOT/spec['path']).resolve()]
    require(len(matches) == 1, 'Unsupported or misplaced official frame')
    frame = matches[0]; spec = FRAMES[frame]
    require(sha(frame_path) == spec['sha256'], 'Wrong official '+frame+' frame bytes')
    require([float(x) for x in config['DIE_AREA']] == spec['die_um'],
            'Official frame and die dimensions disagree')
    return frame


def input_receipts(run, receipt, resumes, frame):
    snap = load(receipt)
    require(snap.get('run') == run.name and snap.get('pdk_revision') == REVISION
            and snap.get('recorded_before_flow') is True, 'Invalid prelaunch receipt')
    command = snap.get('command', [])
    require('--run-tag' in command and command[command.index('--run-tag')+1] == run.name
            and '--from' not in command, 'Original receipt must start this run at synthesis')
    configs = [x for x in command if isinstance(x,str) and x.endswith('.json')
               and Path(x).parts[:1] == ('physical',)]
    require(len(configs) == 1 and '..' not in Path(configs[0]).parts,
            'Original command must name one repository physical config')
    hashes = snap.get('inputs_sha256', {})
    required = [configs[0], 'physical/signoff.sdc', 'physical/magicrc',
        FRAMES[frame]['path'], 'physical/phy_reference.spice',
        *BASE_RTL_SHA256, 'build/physical/phy/gf180_diff_phy.gds',
        'build/physical/phy/gf180_diff_phy.lef', 'tools/gf180_regions_flow.py',
        'tools/gf180_balanced_clockgate_flow.py', 'tools/synthesize_balanced_clockgate.py',
        'tools/classify_regions.py', 'tools/place_regions.py',
        'tools/run_librelane.py', 'tools/run_regions_trial.py']
    require(set(required).issubset(hashes), 'Prelaunch receipt omits implementation inputs')
    require(hashes[FRAMES[frame]['path']] == FRAMES[frame]['sha256'], 'Wrong official '+frame+' frame bytes')
    require(hashes['build/physical/phy/gf180_diff_phy.gds'] == MACRO_GDS
            and hashes['build/physical/phy/gf180_diff_phy.lef'] == MACRO_LEF,
            'Wrong compact analog macro bytes')
    require('tools/gf180_regions_flow.py' in command, 'Unexpected implementation driver')
    require(hashes['physical/signoff.sdc'] == SIGNOFF_SDC, 'Timing constraints differ from verified envelope')
    check_hashes(BASE_RTL_SHA256, ROOT)
    checked = {name: digest for name, digest in hashes.items()}
    check_hashes(checked, ROOT)
    require(bool(resumes) == ('--to' in command),
            'Partial initial run needs continuation receipts; complete run needs none')
    resume_records = []
    for path in resumes:
        record = load(path); resumed = record.get('command', [])
        require(record.get('recorded_before_flow') is True, 'Continuation not recorded before execution')
        require('--run-tag' in resumed and resumed[resumed.index('--run-tag')+1] == run.name,
                'Continuation belongs to another run')
        require('tools/gf180_regions_flow.py' in resumed and '--from' in resumed,
                'Unexpected continuation command')
        hashes = record.get('inputs_sha256', record.get('input_hashes'))
        resolved = bound_hashes(hashes)
        require(any(str(run)+'/' in name for name in resolved),
                'Continuation did not bind saved run state')
        for name, digest in checked.items():
            require(resolved.get(str((ROOT/name).resolve())) == digest,
                    'Continuation omits or changes original implementation input: '+name)
        resume_records.append({'receipt':relative(path), 'sha256':sha(path),
            'input_sha256':hashes, 'from_step':resumed[resumed.index('--from')+1]})
    return snap, checked, [], resume_records


def check_regions(run, report_path, current_inputs, frame):
    """Recompute placement claims from a complete, final-ODB-bound readout.

    The classifier is replayed against the actual mapped netlist/JSON. Region
    ownership describes flattened shared-logic partitioning, not RTL hierarchy.
    Every original state element remains in its assigned physical rectangle;
    only enumerated implementation support cells may be inserted by P&R.
    """
    import importlib.util
    from collections import Counter
    report = load(report_path)
    require(report.get('schema_version') == 1 and report.get('passed') is True
            and report.get('violations') == [], 'Final region audit has not passed')
    paths = {}
    for key in ['input_odb', 'ownership', 'region_spec']:
        entry = report[key]; path = actual_path(entry['path']).resolve()
        require(sha(path) == entry['sha256'], 'Region audit input changed: '+key)
        paths[key] = path
    stream = load(one(run, '*-klayout-streamout/state_in.json'))
    require(sha(paths['input_odb']) == sha(actual_path(stream['odb'])),
            'Region audit does not describe the final GDS source database')
    cfg = load(run/'resolved.json')
    require(paths['region_spec'] == actual_path(cfg['REGIONS_FILE']).resolve(),
            'Region specification differs from resolved flow configuration')
    spec_name = relative(paths['region_spec'])
    require(current_inputs.get(spec_name) == sha(paths['region_spec']),
            'Region rectangles were not bound before implementation')
    for name in ['tools/place_regions.py', 'tools/classify_regions.py', 'tools/audit_regions.py']:
        require(current_inputs.get(name) == sha(ROOT/name),
                'Region implementation/readout source not bound by prelaunch: '+name)
    require(report.get('script_sha256') == sha(ROOT/'tools/audit_regions.py'),
            'Region readout used another script version')
    ownership = load(paths['ownership'])
    require(ownership.get('schema_version') == 1 and ownership.get('top') == TOP,
            'Unexpected ownership map schema/top')
    provenance = ownership['provenance']; bound = {}
    for key, entry in provenance.items():
        path = actual_path(entry['path']).resolve()
        require(sha(path) == entry['sha256'], 'Ownership map input changed: '+key)
        bound[key] = path
    nl = one(run, '*-yosys-synthesis/*.nl.v')
    require(bound['netlist'] == nl.resolve()
            and bound['mapped_json'] == nl.with_suffix(nl.suffix+'.json').resolve(),
            'Ownership map does not describe this exact synthesis run')
    classifier_path = (ROOT/'tools/classify_regions.py').resolve()
    require(bound['classifier'] == classifier_path, 'Unexpected ownership classifier')
    module_spec = importlib.util.spec_from_file_location('regions_classifier_replay', classifier_path)
    classifier = importlib.util.module_from_spec(module_spec)
    module_spec.loader.exec_module(classifier)
    top, cells = classifier.parse_netlist(bound['netlist'], bound['mapped_json'])
    assigned, summary, endpoints = classifier.classify(cells, classifier.liberty_areas(bound.get('liberty')))
    require(top == TOP and assigned == ownership['cells'] and summary == ownership['summary']
            and endpoints == ownership['seed_endpoints'], 'Ownership classifier replay differs')
    require(ownership['totals'] == {'cells':len(cells), 'assigned':len(assigned),
            'unassigned':0, 'flip_flops':598, 'clock_gates':16, 'analog_macros':1},
            'Incomplete ownership inventory')
    regions = load(paths['region_spec'])['regions']
    expected = {'spi','tx','rx','bist','counters','snapshot','infrastructure'}
    require(set(regions) == set(report['regions']) == expected, 'Missing/extra physical regions')
    def box(value):
        require(isinstance(value,list) and len(value) == 4
                and all(isinstance(x,(float,int)) and not isinstance(x,bool) and math.isfinite(x) for x in value)
                and value[0] < value[2] and value[1] < value[3], 'Invalid instance/region rectangle')
        return value
    def inside(inner, outer):
        return inner[0] >= outer[0]-1e-7 and inner[1] >= outer[1]-1e-7 and inner[2] <= outer[2]+1e-7 and inner[3] <= outer[3]+1e-7
    def function_family(master):
        family = re.sub(r'_\d+$','',master).removeprefix('gf180mcu_fd_sc_mcu7t5v0__')
        return {'clkinv':'inv','clkbuf':'buf'}.get(family,family)
    def overlaps(a,b):
        return a[0] < b[2] and b[0] < a[2] and a[1] < b[3] and b[1] < a[3]
    boxes = {name:box(item['bbox_um']) for name,item in regions.items()}
    die = FRAMES[frame]['die_um']
    for name,bounds in boxes.items():
        require(inside(bounds,die), 'Region outside the tile: '+name)
        row = report['regions'][name]
        require(box(row['bbox_um']) == bounds and row['group_name'] == 'functional_'+name
                and row['group_type'] == 'PHYSICAL_CLUSTER' and row['region_type'] == 'EXCLUSIVE',
                'Actual database group rectangle differs: '+name)
    names = sorted(boxes)
    require(not any(overlaps(boxes[a],boxes[b]) for i,a in enumerate(names) for b in names[i+1:]),
            'Physical regions overlap')
    instances = report['instances']
    require(isinstance(instances,list) and len(instances) == load(run/'final/metrics.json')['design__instance__count'],
            'Final region readout does not contain every physical instance')
    require(report.get('instance_count') == len(instances), 'Reported instance count differs')
    rows = report['rows']
    require(rows and len({r['name'] for r in rows}) == len(rows), 'Missing/duplicate physical rows')
    for row in rows:
        bounds = box(row['bbox_um']); membership = [n for n,b in boxes.items() if inside(bounds,b)]
        require(len(membership) == 1 and row['region'] == membership[0],
                'Standard-cell row lies outside its island: '+row['name'])
    actual = {item['name']:item for item in instances}
    require(len(actual) == len(instances), 'Duplicate physical instance')
    original = ownership['cells']; missing = set(original)-set(actual)
    removed = {item['name']:item for item in report['removed_original_instances']}
    require(set(removed) == missing and len(removed) == len(report['removed_original_instances']),
            'Removed mapped cells not fully accounted for')
    for name in missing:
        require(all(removed[name].get(k) == v for k,v in original[name].items()),
                'Removed mapped-cell record differs: '+name)
        require(not re.search(r'__(?:dff|icgtp)', original[name]['type'])
                and original[name]['type'] != 'gf180_diff_phy', 'Original state/macro removed: '+name)
    counts = Counter(); support = Counter(); macros = []
    for name,item in actual.items():
        bounds = box(item['bbox_um']); region = item['region']; kind = item['classification']
        require(inside(bounds,die), 'Physical instance outside die: '+name)
        master = item['master']
        require(item['placement_status'] in ['PLACED','FIRM','LOCKED','COVER'],
                'Unplaced physical instance: '+name)
        if name in original:
            target = original[name]['region']
            require(item['original_region'] == target and region == target,
                    'Original functional ownership changed: '+name)
            if target == 'analog':
                require(kind == 'analog' and master == 'gf180_diff_phy', 'Unexpected analog macro')
                macros.append({'name':name,'master':master,'bbox_um':bounds})
                require(not any(overlaps(bounds,b) for b in boxes.values()), 'PHY overlaps a digital region')
                continue
            require(kind == 'original' and item['group_name'] == 'functional_'+target,
                    'Original functional cell escaped its group: '+name)
            require(function_family(master) == function_family(original[name]['type']),
                    'Mapped logic function changed: '+name)
            counts[target] += 1
        else:
            require(item['original_region'] is None, 'Inserted cell claims original ownership: '+name)
            suffix = master.removeprefix('gf180mcu_fd_sc_mcu7t5v0__')
            require(master != suffix, 'Unexpected inserted library: '+master)
            allowed = {
                'inserted_buffer': r'(?:clkbuf|clkinv|buf|inv|dly[a-d])_\d+',
                'inserted_tie': r'tie[hl](?:_\d+)?',
                'inserted_physical': r'(?:fill(?:cap|tie)?|endcap|decap|tap|welltap|antenna|antennadiode)(?:_\d+)?',
            }
            require(kind in allowed and re.fullmatch(allowed[kind],suffix),
                    'Unrecognized inserted functional logic: '+name+' '+master)
            support[kind] += 1
        require(region in boxes and inside(bounds,boxes[region]) and item['contained'] is True,
                'Instance is outside its declared region: '+name)
    require(report['classification_counts'] == dict(Counter(i['classification'] for i in instances))
            and report['region_counts'] == dict(Counter(i['region'] for i in instances)),
            'Region readout summary counts differ')
    require(len(macros) == 1 and report['analog_macros'] == macros, 'Analog macro inventory differs')
    require(all(counts[name] > 0 for name in expected), 'A functional region is empty')
    ff = [n for n,c in original.items() if re.search(r'__dff',c['type'])]
    gates = [n for n,c in original.items() if re.search(r'__icgtp',c['type'])]
    require(len(ff) == 598 and len(gates) == 16 and set(ff+gates).issubset(actual),
            'Final region inventory lost sequential logic or clock gates')
    files = {relative(p):sha(p) for p in [report_path,*paths.values(),*bound.values()]
             if p.resolve().is_relative_to(ROOT)}
    return {'passed':True, 'report':relative(report_path), 'report_sha256':sha(report_path),
        'final_odb_sha256':sha(paths['input_odb']), 'classifier_replayed':True,
        'digital_regions':7, 'functional_regions':6, 'functional_cells_by_region':dict(sorted(counts.items())),
        'inserted_support_by_class':dict(sorted(support.items())), 'physical_instances':len(instances),
        'removed_combinational_or_tie_cells':len(missing), 'clocked_FFs':598, 'native_ICGs':16,
        'analog_macros':macros, 'files_sha256':files,
        'scope':'Actual final-database placement containment and mapped-netlist ownership; routing, clocks and power can cross region boundaries.'}


def check_final_lvs_bindings(run, candidate, source_pnl, summary):
    directory = candidate/'verification'
    original = one(run, '*-netgen-lvs/lvs_script.lvs')
    local = lambda p: '/work/'+relative(p)
    extraction = directory/(TOP+'.spice')
    script = original.read_text()
    script = re.sub(r'set circuit1 \[readnet spice [^\]]+\]',
                    f'set circuit1 [readnet spice {local(extraction)}]', script)
    script = re.sub(r'/nix/\S+/(?:openlane|librelane)/scripts/netgen/setup.tcl',
                    '/pdk/gf180mcuD/libs.tech/netgen/gf180mcuD_setup.tcl', script)
    script = re.sub(r'/work/\S+/reports/lvs.netgen.rpt',local(directory/'lvs.rpt'),script).replace(' -blackbox','')
    require((directory/'lvs.tcl').read_text() == script,
            'Final LVS script differs from the selected run reference circuit')
    extract_script = f"""gds maskhints yes
gds read {local(candidate/'gds'/(TOP+'.gds'))}
load {TOP}
select top cell
extract do local
extract no capacitance
extract no coupling
extract no resistance
extract no adjust
extract all
ext2spice lvs
ext2spice
quit -noprompt
"""
    require((directory/'extract.tcl').read_text() == extract_script, 'Final extraction script differs')
    for field,path in [('source_lvs_script_sha256',original),('routed_netlist_sha256',source_pnl),
                       ('extract_script_sha256',directory/'extract.tcl'),('lvs_script_sha256',directory/'lvs.tcl'),
                       ('extract_log_sha256',directory/'extract.log'),('netgen_log_sha256',directory/'netgen.log')]:
        require(summary.get(field) == sha(path), 'LVS execution artifact changed: '+field)
    require(summary.get('inputs_unchanged_during_extraction_and_lvs') is True,
            'Missing unchanged-input evidence for extraction/LVS')
    sets = {}
    for kind in ['extraction','lvs']:
        before = load(directory/(kind+'-inputs-before.json'))
        after = load(directory/(kind+'-inputs-after.json'))
        require(before == after == summary.get(kind+'_inputs_sha256'),
                'Incomplete/changed '+kind+' input receipts')
        sets[kind] = bound_hashes(before)
    readnets = re.findall(r'(?m)^(?:set circuit[12] \[)?readnet (spice|verilog) ([^\s\]]+)',script)
    paths = [actual_path(value).resolve() for kind,value in readnets if value != '/dev/null']
    require([(kind,value) for kind,value in readnets if kind == 'verilog' and value != '/dev/null']
            == [('verilog',local(source_pnl))], 'LVS circuit-2 is not this run powered netlist')
    fixed = [candidate/'gds'/(TOP+'.gds'), ROOT/'tools/run_eda.py', ROOT/'scripts/verify_integrated.py',
             original, directory/'extract.tcl', directory/'lvs.tcl',
             TOOLCHAIN/'librelane-3.1.0.dev3/config.json',
             actual_path('/pdk/gf180mcuD/libs.tech/netgen/gf180mcuD_setup.tcl')]
    fixed += [actual_path('/pdk/gf180mcuD/libs.tech/magic/gf180mcuD.'+ext) for ext in ['magicrc','tech','tcl']]
    for kind,checked in sets.items():
        required = {*fixed,*paths} - ({extraction} if kind == 'extraction' else set())
        require(set(checked) == {str(p.resolve()) for p in required},
                'LVS/extraction receipt omits or adds an unexpected input: '+kind)
        for path in required:
            require(checked[str(path.resolve())] == sha(path.resolve()), 'Stale LVS input: '+str(path))
    return {'passed':True,'source_lvs_script_sha256':sha(original),
            'routed_netlist_sha256':sha(source_pnl),'lvs_inputs_sha256':summary['lvs_inputs_sha256'],
            'extraction_inputs_sha256':summary['extraction_inputs_sha256']}


def check_clock_audit(run, directory, expected):
    summary = load(directory/'summary.json')
    require(summary.get('exact_pinned_STA_step_replay') is True and summary.get('inputs_unchanged_during_audit') is True, 'Clock audit is not a bound pinned-step replay')
    require(summary.get('corner_count') == 9 and sorted(summary['corners']) == expected, 'Clock audit must cover all nine extracted corners')
    before = load(directory/'input-hashes.json'); after = load(directory/'input-hashes-after.json')
    require(before == after, 'Clock audit inputs changed during replay')
    checked = bound_hashes(before)
    sta = one(run, '*-openroad-stapostpnr')
    require(checked.get(str((sta/'state_in.json').resolve())) == sha(sta/'state_in.json'), 'Clock replay did not use this exact final STA state')
    require(checked.get(str((sta/'config.json').resolve())) == sha(sta/'config.json'), 'Clock replay did not use this exact final STA config')
    state = load(sta/'state_in.json')
    for key in ['nl','odb','sdc']:
        p = actual_path(state[key]); require(checked.get(str(p.resolve())) == sha(p), f'Clock replay omitted {key}')
    for value in state['spef'].values():
        p = actual_path(value); require(checked.get(str(p.resolve())) == sha(p), 'Clock replay omitted extracted SPEF')
    topology = load(directory/'gate-topology.json')
    require(len(topology) == 16 and all(g['TE_explicit_zero'] is True for g in topology), 'Expected sixteen TE=0 native gates')
    nettext = actual_path(state['nl']).read_text()
    tieh = set(re.findall(r'gf180mcu_fd_sc_mcu7t5v0__tieh\s+\S+\s*\(\s*\.Z\(([^)]+)\)', nettext))
    always = [g for g in topology if g['instance'] == 'balanced_always_icg']
    require(len(always) == 1 and always[0]['E'] in tieh, 'Balancing gate E is not explicitly tied high')
    slack_re = r'([-+]?\d+\.\d+)\s+slack \((?:MET|VIOLATED)\)'
    for corner, row in summary['corners'].items():
        p = directory/'step'/corner/'clockgate_audit'
        require('AUDIT_CLOCK clk PROPAGATED 1' in (p.parent/'sta.log').read_text(), f'{corner}: actual propagated-clock property absent')
        exact = {'ICGs':16,'clocked_FFs':598,'dynamic_ICG_enable_checks':15,
            'constant_enabled_ICG_setup_hold_inapplicable':1,'FF_pulse_check_count':1196,
            'FF_pulse_pin_count':598,'targeted_ICG_pulse_check_count':16,'clockgate_or_pulse_violations':0}
        for key,value in exact.items(): require(row.get(key) == value, f'{corner}: clock coverage {key}')
        for key in ['all_TE_explicit_zero','all_ICG_CLK_Q_edges_traced','all_ICG_pulse_checks_present','always_ICG_E_native_tied_high','clock_actual_is_propagated']:
            require(row.get(key) is True, f'{corner}: missing clock coverage {key}')
        require(row.get('no_clock_warning') is False, f'{corner}: unclocked register warning')
        for key in ['worst_pulse_slack_ns','worst_ICG_setup_slack_ns','worst_ICG_hold_slack_ns']:
            require(math.isfinite(float(row[key])) and row[key] >= 0, f'{corner}: negative clock margin')
        require(len((p/'clocked-register-pins.rpt').read_text().splitlines()) == 598, f'{corner}: raw register coverage differs')
        require('(VIOLATED)' not in (p/'violations.rpt').read_text(), f'{corner}: raw clock violation')
        pulses = (p/'all-pulse-widths.rpt').read_text(); pins = re.findall(r'^Pin: (.+)$', pulses, re.M)
        require(len(pins) == 1196 and len(set(pins)) == 598, f'{corner}: incomplete raw FF pulse checks')
        require(not re.search(r'Warning:.*no clock', (p/'coverage.rpt').read_text(), re.I), f'{corner}: raw no-clock warning')
        pulse_slacks = [float(x) for x in re.findall(slack_re, pulses)]
        require(len(pulse_slacks) == 1196 and min(pulse_slacks) >= 0, f'{corner}: FF pulse violations')
        for gate in topology:
            g = gate['instance']
            for pin in ['clk','q']:
                for edge in ['rise','fall']:
                    text = (p/(g+'-'+pin+'-'+edge+'.rpt')).read_text()
                    require('clock clk ('+edge+' edge)' in text and g+'/'+pin.upper() in text, f'{corner}: untraced {g}/{pin}/{edge}')
            for check in ['enable-setup','enable-hold','pulse-width']:
                text = (p/(g+'-'+check+'.rpt')).read_text()
                if g == 'balanced_always_icg' and check.startswith('enable-'):
                    require('No paths found.' in text, f'{corner}: unexpected dynamic path on constant balancing gate')
                else:
                    values = [float(x) for x in re.findall(slack_re, text)]
                    require(values and min(values) >= 0, f'{corner}: missing/violated {g}/{check}')
                    if check.startswith('enable-'): require('clock gating-check end-point clocked by clk' in text, 'Missing native clock-gate check')
    return {'summary':relative(directory/'summary.json'), 'summary_sha256':sha(directory/'summary.json'),
        'input_sha256':before, 'report_sha256':{str(p.relative_to(directory)):sha(p) for p in directory.rglob('*') if p.is_file() and p.suffix in ['.rpt','.json','.tcl','.log']}, 'passed':True}

def check_analog():
    package = ROOT/'experiments/compact-phy'; manifest = load(package/'manifest.json')
    check_hashes(manifest['files_sha256'], package)
    require(sha(package/'selected/gf180_diff_phy.gds') == MACRO_GDS and sha(package/'selected/gf180_diff_phy.lef') == MACRO_LEF, 'Selected macro changed')
    verification = load(package/'evidence/verification.json')
    require(verification['passed'] is True and verification['devices'] == 29 and verification['drc_errors'] == 0 and verification['macro_um'] == [125,65], 'Compact Magic/LVS evidence incomplete')
    require(verification['reference_spice_sha256'] == sha(ROOT/'physical/phy_reference.spice'), 'Compact macro LVS reference differs')
    require(verification['gds_sha256'] == MACRO_GDS and verification['lef_sha256'] == MACRO_LEF and verification['pex_sha256'] == MACRO_PEX, 'Compact macro evidence hashes differ')
    pex = ROOT/'build/physical/phy/pex/phy_pex.spice'; switch = ROOT/'build/analog/access-switch/tt_asw_5v0.spice'
    require(sha(pex) == MACRO_PEX, 'Loaded tests use another compact extraction')
    matrices = []; files = {relative(package/'manifest.json'):sha(package/'manifest.json'),relative(pex):sha(pex),relative(switch):sha(switch)}
    for folder,supply in [('pex-phy',5.0),('pex-phy-vapwr3p3',3.3)]:
        directory = ROOT/'build/analog'/folder; s = load(directory/'summary.json')
        require(s['passed'] is True and s['pdk_revision'] == REVISION and s['cases'] == 30 and len(s['results']) == 30 and s['checked_bit_decisions'] == 3600, 'Fresh analog matrix incomplete')
        require(s['gds_sha256'] == MACRO_GDS and s['pex_sha256'] == MACRO_PEX and s['switch_spice_sha256'] == sha(switch), 'Fresh analog matrix stale')
        require(s['assumptions']['switch_VAPWR_V'] == supply, 'Wrong switch supply case')
        for name,h in s['model_sha256'].items(): require(sha(TOOLCHAIN/'pdk/gf180mcuD/libs.tech/ngspice'/name) == h, 'Analog model changed')
        for case in s['results']:
            require(case['passed'] is True and case['checked_bit_decisions'] == 120 and not case['bad_bit_samples'], 'Analog case failed')
            d = directory/case['name']; require(sha(d/'test.spice') == case['deck_sha256'] and sha(d/'wave.dat') == case['wave_sha256'], 'Analog waveform/deck mismatch')
            for name in ['test.spice','ngspice.log','wave.dat']: files[relative(d/name)] = sha(d/name)
        files[relative(directory/'summary.json')] = sha(directory/'summary.json')
        matrices.append({'path':relative(directory/'summary.json'),'sha256':sha(directory/'summary.json'),'cases':30,'checked_bit_decisions':3600,'switch_VAPWR_V':supply})
    return {'passed':True,'macro_um':[125,65],'devices':29,'gds_sha256':MACRO_GDS,'lef_sha256':MACRO_LEF,'pex_sha256':MACRO_PEX,
        'loaded_cases_passed':60,'checked_bit_decisions':7200,'matrices':matrices,'files_sha256':files,
        'limitations':['Standalone Magic DRC0 and full29-device LVS; archived standalone KLayout DCF.1a remains disclosed. Final integrated fill/precheck independently required.', 'Macro-only extracted RC; no integrated digital coupling/noise, mismatch, switch RC, independent switch LVS or post-fill RC claim.']}

def validate_regions_fill(official_report, export, final_gds, supplemental_report=None, chain_proof=None, frame='2x2'):
    """Preserve the official fill validator and separately prove bounded closure.

    Supplemental fill is an explicitly custom second stage. It cannot waive any
    final DRC/LVS/precheck, remove dummy COMP, or change any other layer/label.
    The original official stage and its failed final precheck remain immutable.
    """
    official = load(official_report)
    intermediate = local_path(official['output']).resolve()
    official_source = local_path(official['source']).resolve()
    validate_fill(official_report,export,intermediate if supplemental_report else final_gds)
    files = {official_report, intermediate, official_source}
    files.update(p for p in official_report.parent.rglob('*') if p.is_file())
    result = {'mode':'official_comp_only','official_report':relative(official_report),
              'official_report_sha256':sha(official_report),'official_output_sha256':sha(intermediate),
              'supplemental_report':None,'chain_proof':None}
    if supplemental_report:
        require(frame in FRAMES, 'Unsupported supplemental-fill frame')
        expected_bbox = FRAMES[frame]['die_um']
        require(chain_proof is not None, 'Supplemental COMP needs an independent full-chain geometry proof')
        supplement = load(supplemental_report)
        require(supplement.get('passed') is True and supplement.get('inputs_unchanged') is True,
                'Supplemental fill evidence incomplete')
        require(local_path(supplement['source']).resolve() == intermediate
                and supplement['source_gds_sha256'] == sha(intermediate), 'Official-to-supplemental hash chain broken')
        require(local_path(supplement['output']).resolve() == final_gds
                and supplement['gds_sha256'] == sha(final_gds), 'Supplemental output is not the final candidate')
        require('Custom additive' in supplement['scope'] and 'not an official algorithm modification' in supplement['scope'],
                'Supplemental fill provenance incorrectly presents an official algorithm')
        checked = bound_hashes(supplement['input_sha256'])
        generators = [Path(name) for name,digest in checked.items()
                      if Path(name).suffix == '.py' and digest == supplement['generator_sha256']]
        require(len(generators) == 1, 'Supplemental generator missing or ambiguous')
        generator = generators[0]
        if frame == '1x2':
            require(generator.resolve() == (ROOT/'scripts/close_compact_regions_comp.py').resolve(),
                    'Compact closure must use its separately reviewed generator')
            require(supplement.get('frame') == '1x2'
                    and supplement.get('frame_sha256') == FRAMES[frame]['sha256'],
                    'Compact closure frame provenance differs')
            require(any(Path(name).name == 'tt_analog_1x2.def' and digest == FRAMES[frame]['sha256']
                        for name,digest in checked.items()), 'Compact closure omits the pinned official frame')
            require(official['dummy_comp_added_area_um2'] == 825
                    and official['dummy_comp_added_regions'] == 33,
                    'Compact closure is restricted to the reviewed official-fill geometry')
        before = load(supplemental_report.parent/'inputs-before.json'); after = load(supplemental_report.parent/'inputs-after.json')
        require(before == after == supplement['input_sha256'], 'Supplemental inputs changed during execution')
        require(checked.get(str(intermediate)) == sha(intermediate), 'Supplemental receipt omits official output')
        pdk_base = '/pdk/gf180mcuD/libs.tech/klayout/tech/'
        for key,name in [('official_comp_algorithm_sha256','scripts/fill_comp.rb'),
                         ('official_drc_dummy_comp_sha256','drc/rule_decks/dummy_comp.rb'),
                         ('official_drc_deck_sha256','drc/gf180mcu.drc')]:
            path = actual_path(pdk_base+name).resolve()
            require(supplement[key] == sha(path) == checked.get(str(path)), 'Supplemental deck/algorithm changed: '+key)
        lattice = supplement['lattice']
        require(lattice['basis_um'] == [[8,1.6],[1.6,8]] and lattice['origin_um'] == [0,0]
                and lattice['square_um'] == [5,5] and 'bbox lower-left' in lattice['origin_semantics'],
                'Supplemental squares do not use the verified official lattice')
        marker = ('polygon: (10,36.095;10,59.2;32,59.2;32,36.095)' if frame == '1x2'
                  else 'polygon: (149,10;149,30.4;157,30.4;157,32;178.89,32;178.89,10)')
        require(supplement['marker'] == marker, 'Supplement targets an unreviewed density marker')
        squares = supplement['added_squares']
        require(isinstance(squares,list) and 0 < len(squares) <= (1 if frame == '1x2' else 8), 'Unbounded supplemental fill')
        if frame == '1x2':
            require(squares == [{'lattice_indices':[2,5], 'bbox_um':[24.0,43.2,29.0,48.2]}],
                    'Compact supplemental geometry differs from the independently reviewed square')
        indices = set()
        for item in squares:
            ij = item['lattice_indices']; bounds = item['bbox_um']
            require(len(ij) == 2 and all(isinstance(x,int) and not isinstance(x,bool) for x in ij), 'Invalid lattice indices')
            require(tuple(ij) not in indices, 'Duplicate supplemental square'); indices.add(tuple(ij))
            i,j = ij; x=8*i+1.6*j; y=1.6*i+8*j
            require(len(bounds) == 4 and all(math.isfinite(float(a)) and abs(a-b) < 1e-7
                    for a,b in zip(bounds,[x,y,x+5,y+5])), 'Supplemental box is not a full lattice-aligned5x5 square')
            if frame == '1x2':
                require(x >= 10-1e-7 and y >= 36.095-1e-7 and x+5 <= 32+1e-7 and y+5 <= 59.2+1e-7,
                        'Compact supplemental square escapes the sole residual marker')
            else:
                require(x >= 149-1e-7 and y >= 10-1e-7 and x+5 <= 178.89+1e-7 and y+5 <= 32+1e-7
                        and (y+5 <= 30.4+1e-7 or x >= 157-1e-7), 'Supplemental square escapes the sole residual marker')
        require(supplement['added_area_um2'] == 25*len(squares) and supplement['added_regions'] == len(squares),
                'Supplemental geometry amount differs from recorded squares')
        for key in ['all_other_layers_unchanged','labels_unchanged','bbox_unchanged']:
            require(supplement.get(key) is True, 'Supplemental geometry preservation missing: '+key)
        require(supplement.get('dummy_comp_removals') is False and supplement['bbox_um'] == expected_bbox
                and supplement['local_dcf_derivation_remaining'] == 0, 'Incomplete supplemental geometry proof')
        def xor_check(rows,area):
            require(isinstance(rows,list) and rows, 'Missing all-layer XOR inventory')
            values = {(row['layer'],row['datatype']):row for row in rows}
            require(len(values) == len(rows), 'Duplicate XOR layer')
            require(set(values) == {(r['layer'],r['datatype']) for r in official['xor_layers']},
                    'XOR proof omitted/added an unexpected layer')
            require([key for key,row in values.items() if row['unchanged'] is not True] == [(22,4)],
                    'A layer other than dummy COMP changed')
            for key,row in values.items():
                require(abs(float(row['xor_area_um2'])-(area if key == (22,4) else 0)) < 1e-7,
                        'XOR area does not match strict additive COMP contract')
        xor_check(supplement['xor_layers'],supplement['added_area_um2'])
        # Retain and verify the prior failed official-precheck evidence. This
        # failure is never replaced by a pass flag in the new candidate.
        old_candidate = intermediate.parent.parent
        prior = load(old_candidate/'precheck/summary.json')
        require(prior['passed'] is False and prior['gds_sha256'] == sha(intermediate)
                and prior['tests'] == 12 and prior['failures']+prior['errors'] == 1
                and prior['skipped'] == 0 and prior['returncode'] != 0,
                'Original residual-density precheck evidence missing/changed')
        check_hashes(prior['input_sha256'],old_candidate)
        check_hashes(prior['report_sha256'],old_candidate/'precheck')
        xml = ET.parse(old_candidate/'precheck/drc_gf180mcuD.xml')
        items = xml.findall('.//item')
        require(len(items) == 1 and items[0].findtext('category').strip("'") == 'DCF.1a'
                and items[0].findtext('values/value') == marker, 'Original failure was not the bounded DCF.1a marker')
        proof = load(chain_proof)
        proof_files = validate_comp_chain_proof(proof,chain_proof,official_source,intermediate,final_gds,official,supplement,xor_check,frame)
        files.update(proof_files)
        files.update([supplemental_report,chain_proof,generator,supplemental_report.parent/'inputs-before.json',supplemental_report.parent/'inputs-after.json'])
        files.update(Path(name) for name in checked if Path(name).is_relative_to(ROOT))
        files.update(p for p in (old_candidate/'precheck').rglob('*') if p.is_file())
        result.update(mode='official_comp_then_custom_tile_comp',supplemental_report=relative(supplemental_report),
            supplemental_report_sha256=sha(supplemental_report),chain_proof=relative(chain_proof),chain_proof_sha256=sha(chain_proof),
            supplemental_squares=squares,supplemental_area_um2=supplement['added_area_um2'],
            original_failed_precheck=relative(old_candidate/'precheck/summary.json'),
            original_failed_precheck_sha256=sha(old_candidate/'precheck/summary.json'))
    else:
        require(chain_proof is None, 'Full-chain proof supplied without a supplemental stage')
    result['final_gds_sha256'] = sha(final_gds)
    result['files_sha256'] = {relative(p):sha(p) for p in sorted(files) if p.resolve().is_relative_to(ROOT)}
    return result


def validate_comp_chain_proof(proof,path,source,intermediate,output,official,supplement,xor_check,frame='2x2'):
    require(proof.get('passed') is True and proof.get('inputs_unchanged') is True,
            'Independent COMP-chain proof incomplete')
    require(proof.get('allowed_changes') == 'Additions only on22/4 (Dummy COMP), with no removals. All other layer regions, labels and tile extent exactly unchanged.',
            'Independent COMP proof changed the additive-only contract')
    for key,digest_key,actual in [('raw_export','raw_export_sha256',source),
                                  ('official','official_sha256',intermediate),('final','final_sha256',output)]:
        require(local_path(proof[key]).resolve() == actual and proof[digest_key] == sha(actual),
                'Combined COMP proof source/output mismatch: '+key)
    script = local_path(proof['script']).resolve(); generator = local_path(proof['generator']).resolve()
    if frame == '1x2':
        require(proof.get('supplemental_geometry_equals_declared_squares') is True,
                'Independent proof did not compare the actual added geometry with declared squares')
        require(script == (ROOT/'scripts/verify_compact_regions_fill_chain.py').resolve(),
                'Compact closure must use its independent reviewed chain verifier')
    require(script != generator and proof['script_sha256'] == sha(script)
            and proof['generator_sha256'] == sha(generator) == supplement['generator_sha256'],
            'Independent proof/generator source changed')
    before = proof['inputs_before']; after = proof['inputs_after']
    require(before == after, 'Combined proof inputs changed during execution')
    checked = bound_hashes(before)
    reports = [Path(name) for name,digest in checked.items()
               if Path(name).suffix == '.json' and digest == proof['generator_report_sha256']]
    require(len(reports) == 1 and load(reports[0]) == supplement, 'Combined proof references another supplemental report')
    require(set(checked) == {str(p.resolve()) for p in [source,intermediate,output,script,generator,reports[0]]},
            'Combined proof did not bind its exact six source artifacts')
    require(proof['added_boxes_um'] == [x['bbox_um'] for x in supplement['added_squares']]
            and proof['added_lattice_indices'] == [x['lattice_indices'] for x in supplement['added_squares']]
            and proof['lattice_origin_um'] == [0,0] and proof['row_step_um'] == [8,1.6]
            and proof['column_step_um'] == [1.6,8] and proof['lattice_anchor'] == 'box_lower_left',
            'Independent proof differs on supplemental squares/lattice')
    first_area = official['dummy_comp_added_area_um2']; extra_area = supplement['added_area_um2']
    first_count = official['dummy_comp_added_regions']; extra_count = supplement['added_regions']
    for key,a,b,area,count in [('official_stage',source,intermediate,first_area,first_count),
                              ('supplemental_stage',intermediate,output,extra_area,extra_count),
                              ('combined',source,output,first_area+extra_area,first_count+extra_count)]:
        row = proof[key]
        require(local_path(row['source']).resolve() == a and local_path(row['output']).resolve() == b
                and row['source_gds_sha256'] == sha(a) and row['gds_sha256'] == sha(b),
                'Independent chain stage is detached: '+key)
        require(row['no_dummy_comp_removals'] is True and row['labels_unchanged'] is True
                and row['bbox_unchanged'] is True and row['bbox_um'] == FRAMES[frame]['die_um'],
                'Independent stage changes existing geometry/labels/bbox: '+key)
        require(row['dummy_comp_added_area_um2'] == area and row['dummy_comp_added_regions'] == count,
                'Independent stage added geometry count/area differs: '+key)
        xor_check(row['xor_layers'],area)
    return {script,generator,reports[0]}


def audit(run, candidate, receipt, resumes, clock_audit, region_audit, check_only=False, official_fill=None, supplemental_fill=None, fill_chain_proof=None):
    require(run.is_relative_to(ROOT) and candidate.is_relative_to(ROOT/'build'), 'Use run inside repo and a candidate inside build')
    require(candidate.is_dir(), 'Candidate does not exist; complete routing/export first')
    out = candidate/'physical-audit'
    require(check_only or not out.exists(), 'Refusing to overwrite candidate physical audit')
    config = load(run / 'resolved.json')
    frame = selected_frame(config)
    snap, current_inputs, input_exceptions, resume_records = input_receipts(run, receipt, resumes, frame)
    require(config['PDK'] == 'gf180mcuD' and config['SYNTH_ARITH_TREE'] is False,
            'Wrong PDK or missing verified synthesis workaround')
    for key in ['PNR_SDC_FILE','SIGNOFF_SDC_FILE']:
        require(actual_path(config[key]).resolve() == (ROOT/'physical/signoff.sdc').resolve()
                and sha(actual_path(config[key])) == SIGNOFF_SDC, 'Relaxed/different timing constraint source: '+key)
    require(config['RSZ_DONT_TOUCH_RX'] == r'^ua\[[0-7]\]$', 'Analog pad preservation setting differs')
    expected = sorted(load(ROOT / 'tools/target.json')['sta_corners'])
    require(config['RT_MAX_LAYER'] == 'Metal4', 'Forbidden top routing layer')
    require(float(config['CLOCK_PERIOD']) == 625 and config['STD_CELL_LIBRARY'] == 'gf180mcu_fd_sc_mcu7t5v0', 'Wrong compact clock/library')
    macro = config['MACROS']['gf180_diff_phy']
    require(len(macro['gds']) == len(macro['lef']) == 1 and sha(actual_path(macro['gds'][0])) == MACRO_GDS and sha(actual_path(macro['lef'][0])) == MACRO_LEF, 'Resolved flow macro is not selected compact macro')
    info = load(candidate / 'info.yaml')['project']
    require(info['tiles'] == frame and info['top_module'] == TOP and info['analog_pins'] == 4 and info['uses_vapwr'] is False, 'Wrong compact candidate metadata')
    require(len(expected) == 9 and sorted(config['STA_CORNERS']) == expected, 'Wrong timing corners')
    require(config['SCL_POWER_PINS'] == ['VDD', 'VNW']
            and config['SCL_GROUND_PINS'] == ['VSS', 'VPW'], 'Wrong native supply/well pin mapping')
    source_gds = one(run, '*-klayout-streamout/*.klayout.gds')
    source_lef = one(run, '*-magic-writelef/*.lef')
    source_pnl = one(run, '*-openroad-fillinsertion/*.pnl.v')
    metrics_path = run / 'final/metrics.json'; metrics = load(metrics_path)
    sta_dir = one(run, '*-openroad-stapostpnr')
    timing = load(sta_dir / 'state_out.json')['metrics']
    sta_in = load(sta_dir / 'state_in.json')
    require(set(sta_in['spef']) == {'min_*', 'nom_*', 'max_*'}, 'Missing extracted RC corner')
    for corner in ['min', 'nom', 'max']:
        require(local_path(sta_in['spef'][corner + '_*']).resolve()
                == one(run, f'*-openroad-rcx/{corner}/*.spef').resolve(), 'STA SPEF source mismatch')
    stems = ['timing__setup_vio__count', 'timing__hold_vio__count',
             'design__max_slew_violation__count', 'design__max_cap_violation__count']
    for stem in stems:
        require(sorted(k.split('__corner:',1)[1] for k in timing if k.startswith(stem+'__corner:')) == expected, 'Missing/extra extracted timing corner metrics')
    rows = []
    for corner in expected:
        row = {'corner': corner}
        for stem in stems:
            require(timing[stem + '__corner:' + corner] == 0, f'Timing/electrical violation: {corner} {stem}')
        for kind, rpt in [('setup', 'max'), ('hold', 'min')]:
            value = float(timing[f'timing__{kind}__ws__corner:' + corner])
            require(math.isfinite(value) and value >= 0, 'Negative or invalid slack')
            text = (sta_dir / corner / f'ws.{rpt}.rpt').read_text()
            actual = float(next(x.split(':', 1)[1].strip() for x in text.splitlines() if x.startswith(corner + ':')))
            require(abs(value - actual) < 1e-9, 'Fresh corner report disagrees with metrics')
            row[kind + '_slack_ns'] = value
        rows.append(row)
    zero_keys = stems + ['route__drc_errors', 'magic__drc_error__count',
        'design__lvs_error__count', 'design__power_grid_violation__count',
        'antenna__violating__pins', 'antenna__violating__nets', 'route__antenna_violation__count',
        'design__critical_disconnected_pin__count', 'design__inferred_latch__count',
        'design__instance_unmapped__count']
    for key in zero_keys:
        require(metrics.get(key) == 0, f'Physical metric missing/nonzero: {key}')
    for key, value in metrics.items():
        if key.startswith('design__lvs_') and key.endswith('__count'):
            require(value == 0, f'LVS mismatch: {key}')
    raw_rules = load(one(run, '*-klayout-drc/reports/drc.klayout.json'))
    nonzero_rules = {k: v for k, v in raw_rules.items() if k != 'total' and v}
    raw_drc = metrics['klayout__drc_error__count']
    require(raw_rules.get('total', sum(nonzero_rules.values())) == raw_drc, 'Raw DRC total mismatch')
    require(not nonzero_rules or nonzero_rules == {'DCF.1a': raw_drc}, 'Unexpected raw DRC rule failure')
    gds = candidate / 'gds' / (TOP + '.gds'); final_hash = sha(gds)
    export = load(candidate / 'export.json')
    require(local_path(export['run']).resolve() == run and export['frame'] == frame and export['frame_sha256'] == FRAMES[frame]['sha256'], 'Export run/frame mismatch')
    require((candidate/'gds'/(TOP+'.v')).read_text() == source_pnl.read_text()+'\n'+(ROOT/'rtl/gf180_diff_phy_blackbox.v').read_text(), 'Candidate netlist differs from actual routed powered netlist')
    require(export['source_gds_sha256'] == sha(source_gds)
            and export['conductive_geometry_unchanged'] is True and export['changed_layers'] == [],
            'Export/source geometry proof mismatch')
    require(export.get('source_lef_sha256') == sha(source_lef)
            and export.get('lef_sha256') == sha(candidate/'lef'/(TOP+'.lef')),
            'Exported LEF is stale or detached from the selected Magic view')
    fill_path = official_fill or candidate / 'gds' / (TOP + '-comp-fill') / 'summary.json'
    fill_chain = validate_regions_fill(fill_path,export,gds,supplemental_fill,fill_chain_proof,frame)
    lvs_path = candidate / 'verification/summary.json'; lvs = load(lvs_path)
    require(lvs['passed'] is True and lvs['gds_sha256'] == final_hash, 'Final filled-GDS LVS missing/stale')
    require(lvs['reference_spice_sha256'] == sha(ROOT / 'physical/phy_reference.spice'), 'Stale LVS reference')
    require(lvs['lvs_report_sha256'] == sha(candidate / 'verification/lvs.rpt'), 'LVS report hash mismatch')
    require(lvs['extracted_spice_sha256'] == sha(candidate/'verification'/(TOP+'.spice')), 'Final LVS extraction changed')
    lvs_text=(candidate/'verification/lvs.rpt').read_text()
    require('Final result: Circuits match uniquely.' in lvs_text and 'cell gf180_diff_phy is a black box' not in lvs_text.lower() and re.search(r'Number of devices:\s+29', lvs_text), 'Final LVS lacks full29-device unique match')
    lvs_bindings = check_final_lvs_bindings(run,candidate,source_pnl,lvs)
    pre_path = candidate / 'precheck/summary.json'; pre = load(pre_path)
    require(pre['passed'] is True and pre['gds_sha256'] == final_hash
            and pre['tests'] == 12 and all(pre[k] == 0 for k in ['failures','errors','skipped','returncode']),
            'Final filled-GDS precheck missing/incomplete/stale')
    require(pre['tt_tools_commit'] == load(ROOT/'tools/target.json')['tt_tools_commit'], 'Final precheck used wrong support tools')
    require(set(pre['input_sha256']) == {'gds/'+TOP+'.gds','gds/'+TOP+'.v','lef/'+TOP+'.lef','info.yaml','src/project.v'}, 'Precheck did not bind all candidate artifacts/metadata')
    check_hashes(pre['input_sha256'], candidate); check_hashes(pre['report_sha256'], candidate / 'precheck')
    xml = ET.parse(candidate / 'precheck/results.xml')
    require({x.get('name') for x in xml.findall('.//testcase')} == PRECHECK_NAMES
            and len(xml.findall('.//testcase')) == 12
            and not any(xml.findall('.//' + x) for x in ['failure','error','skipped']), 'Incomplete precheck XML')
    routed_path = ROOT / 'build/rtl' / run.name / 'summary.json'; routed = load(routed_path)
    require(routed['passed'] and routed['all_modes_passed'] and routed['tests'] == 44, 'Routed regressions incomplete')
    for mode in ['functional','nominal_specify']:
        require(routed['modes'][mode]['passed'] and routed['modes'][mode]['tests'] == 44 and routed['modes'][mode]['returncode'] == 0, 'Routed mode failed')
    check_hashes(routed['inputs_sha256'])
    require(routed['inputs_sha256'][str(source_pnl)] == sha(source_pnl), 'Routed netlist receipt mismatch')
    text = source_pnl.read_text()
    analog_lines = [s.strip() for s in text.splitlines() if any('ua[' + str(i) + ']' in s for i in range(4))]
    require(len(analog_lines) == 4 and set(analog_lines) ==
            {'.txp(ua[0]),', '.txn(ua[1]),', '.rxp(ua[2]),', '.rxn(ua[3]),'}, 'Unexpected cell/load on analog pads')
    bindings = re.findall(r'\.(VDD|VNW|VSS|VPW)\(\s*([^)]*)\)', text)
    expected_power = {'VDD':'VDPWR','VNW':'VDPWR','VSS':'VGND','VPW':'VGND'}
    require(bindings and all(net.strip() == expected_power[pin] for pin,net in bindings), 'Incorrect native power/well binding')
    counts = {pin:sum(p == pin for p,n in bindings) for pin in expected_power}
    require(all(v > 0 for v in counts.values()), 'Missing supply/well connections')
    result = {'passed': True, 'status':'FINAL_FILLED_CANDIDATE_CHECKS_PASS', 'run':run.name,
        'pdk_revision':REVISION, 'source_gds_sha256':sha(source_gds),
        'source_lef_sha256':sha(source_lef), 'source_pnl_sha256':sha(source_pnl),
        'final_gds_sha256':final_hash, 'raw_flow_passed':raw_drc == 0,
        'raw_klayout_drc_categories':nonzero_rules, 'raw_klayout_drc_count':raw_drc,
        'fill_report':relative(fill_path), 'fill_chain':fill_chain, 'final_precheck_report':relative(pre_path),
        'final_lvs_report':relative(lvs_path), 'final_lvs_bindings':lvs_bindings, 'routed_report':relative(routed_path),
        'sta_scope':'Nine extracted min/nom/max RC corners before additive Dummy COMP fill; no post-fill RC/SDF claim.',
        'clock_period_ns':625, 'clock_uncertainty_ns':0.25, 'clock_transition_ns':0.15,
        'timing_derating':{'early':0.95,'late':1.05}, 'synthesis_arith_tree':False,
        'stdcell_area_um2':metrics['design__instance__area__stdcell'],
        'stdcell_count':metrics['design__instance__count__stdcell'],
        'macro_area_um2':metrics['design__instance__area__macros'],
        'core_area_um2':metrics['design__core__area'],
        'digital_utilization':metrics['design__instance__utilization__stdcell'],
        'combined_core_occupancy':metrics['design__instance__utilization'],
        'worst_setup_slack_ns':min(x['setup_slack_ns'] for x in rows),
        'worst_hold_slack_ns':min(x['hold_slack_ns'] for x in rows),
        'precheck_tests':12, 'routed_tests_each_mode':44,
        'notes':['Raw DCF.1a failures retained unchanged; final filled GDS separately passes all official checks and independent full transistor LVS.',
                 'Only additive layer22/4 Dummy COMP fill was allowed; all other mask geometry, labels and tile extent unchanged.',
                 'Analog macro is blackboxed in digital STA and separately qualified in SPICE; no analog timing/noise claim from STA.',
                 'Nominal specify regression is partial simulator-path sanity, not SDF; unsupported ifnone paths are disclosed.',
                 'Shuttle/package/board, full post-fill integration and silicon qualification remain.']}
    clock = check_clock_audit(run, clock_audit, expected)
    analog = check_analog()
    regions = check_regions(run, region_audit, current_inputs, frame)
    result.update(frame=frame, die_um=FRAMES[frame]['die_um'][2:], region_audit=regions, original_prelaunch_receipt=relative(receipt),
        original_prelaunch_receipt_sha256=sha(receipt), historical_input_exceptions=input_exceptions,
        clock_audit=clock, compact_analog=analog, continuation_receipts=resume_records,
        source_input_sha256=current_inputs, candidate_sha256={str(p.relative_to(candidate)):sha(p) for p in [gds,candidate/'lef'/(TOP+'.lef'),candidate/'gds'/(TOP+'.v'),candidate/'info.yaml',candidate/'src/project.v']})
    if check_only:
        print(json.dumps({'passed':True,'written':False,'run':run.name,'final_gds_sha256':final_hash},indent=2)); return result
    out.mkdir()
    shutil.copyfile(metrics_path, out/'flow-metrics.json')
    shutil.copyfile(run/'resolved.json', out/'resolved-config.json')
    shutil.copyfile(receipt, out/'original-prelaunch-receipt.json')
    for entry in input_exceptions:
        p = ROOT/entry['archive_path']; destination=out/'historical-inputs'/entry['original_path']; destination.parent.mkdir(parents=True,exist_ok=True); shutil.copyfile(p,destination)
    for i,p in enumerate(resumes): shutil.copyfile(p,out/f'continuation-{i}.json')
    write_json(out/'timing-corners.json',{'scope':result['sta_scope'],'corners':rows})
    write_json(out/'analog-and-power-audit.json',{'passed':True,'source_pnl_sha256':sha(source_pnl),'analog_connections':analog_lines,'native_pin_to_net':expected_power,'native_pin_binding_counts':counts,'critical_disconnected_pins':metrics['design__critical_disconnected_pin__count']})
    write_json(out/'current-inputs-sha256.json',current_inputs)
    write_json(out/'compact-analog-summary.json',analog)
    write_json(out/'summary.json',result)
    write_json(out/'manifest.json',{str(p.relative_to(out)):sha(p) for p in out.rglob('*') if p.is_file()})
    print(json.dumps({'passed':True,'written':relative(out),'run':run.name,'final_gds_sha256':final_hash},indent=2))
    return result

if __name__ == '__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('run',type=Path);p.add_argument('candidate',type=Path)
    p.add_argument('--prelaunch',required=True,type=Path)
    p.add_argument('--resume-receipt',action='append',default=[],type=Path)
    p.add_argument('--clock-audit',required=True,type=Path)
    p.add_argument('--region-audit',required=True,type=Path)
    p.add_argument('--official-fill',type=Path)
    p.add_argument('--supplemental-fill',type=Path)
    p.add_argument('--fill-chain-proof',type=Path)
    p.add_argument('--check-only',action='store_true')
    a=p.parse_args()
    try: audit(a.run.resolve(),a.candidate.resolve(),a.prelaunch.resolve(),[x.resolve() for x in a.resume_receipt],a.clock_audit.resolve(),a.region_audit.resolve(),a.check_only,a.official_fill.resolve() if a.official_fill else None,a.supplemental_fill.resolve() if a.supplemental_fill else None,a.fill_chain_proof.resolve() if a.fill_chain_proof else None)
    except (ValueError,KeyError,OSError,ET.ParseError) as e: sys.exit('Region candidate audit refused: '+str(e))
