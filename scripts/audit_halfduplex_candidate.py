#!/usr/bin/env python3
"""Validate the completed two-pin half-duplex GF26e 1x2 candidate.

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

MACRO_GDS = 'd45e568f22e0e08ffc3465b5ac601921355e8775bcb4c4af2c9c96a067ad1bee'
MACRO_LEF = 'e2e67a4c877223d18df0dc702a595c38d3344afc267b27196021b8d104db6686'
MACRO_PEX = '46d69751fefc73f73bed85e63a1c8e0bc0d0a5db5eda4157e9bc880fad86db43'
FRAMES = {
    '1x2': {'path':'physical/tt_analog_1x2.def',
            'sha256':'482a4daa330ae746487a5b43fd40bec12284885fd3039410308f6aa87e03756e',
            'die_um':[0,0,346.64,325.36]},
    '2x2': {'path':'physical/tt_analog_2x2.def',
            'sha256':'fd309cb25df7de3a4cef0b57f9858274663291ce6d449fd48ef1b57d129ed3ba',
            'die_um':[0,0,711.2,325.36]},
}
EXPECTED_MAPPING = {'flip_flops':599, 'functional_clock_gates':15,
                    'balanced_direct_flip_flops':319, 'total_clock_gates':16}
sys.path.insert(0, str(ROOT/'tools'))
from design_contract import load_contract, validate_config_rtl, mapped_clock_inventory
from halfduplex_checks import validate_metadata, validate_phy_lvs, validate_phy_connections
from row_phase_acceptance import validate_row_phase
from boundary_tap_acceptance import validate_boundary_taps

def require_contract_binding(binding, contract):
    require(isinstance(binding,dict) and set(binding)=={'path','sha256'},
            'Missing or unknown design-contract binding schema')
    require(actual_path(binding['path']).resolve()==Path(contract['_binding']['path']).resolve()
            and binding['sha256']==contract['_binding']['sha256'], 'Design contract binding differs')

def reviewed_contract(path):
    require(path is not None, 'Explicit two-pin design contract is required')
    contract=load_contract(path)
    require(contract['expected_mapping']==EXPECTED_MAPPING, 'Unreviewed two-pin state/clock inventory')
    require(contract['top']==TOP and contract['macro']['width_um']==140
            and contract['macro']['height_um']==67, 'Unreviewed two-pin top/macro geometry')
    require(contract['macro']['device_counts']=={'nfet_03v3':13,'pfet_03v3':13,'ppolyf_u_1k':13},
            'Unreviewed two-pin analog device inventory')
    return contract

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


def input_receipts(run, receipt, resumes, frame, contract):
    snap = load(receipt)
    require(snap.get('run') == run.name and snap.get('pdk_revision') == REVISION
            and snap.get('recorded_before_flow') is True, 'Invalid prelaunch receipt')
    require_contract_binding(snap.get('design_contract'),contract)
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
        *contract['rtl_inputs_sha256'], *contract['other_inputs_sha256'], relative(Path(contract['_binding']['path'])),
        'experiments/halfduplex-phy/selected/gf180_diff_phy.gds',
        'experiments/halfduplex-phy/selected/gf180_diff_phy.lef', 'tools/gf180_regions_flow.py',
        'tools/gf180_balanced_clockgate_flow.py', 'tools/synthesize_balanced_clockgate.py',
        'tools/classify_regions.py', 'tools/place_regions.py',
        'tools/run_librelane.py', 'tools/run_regions_trial.py']
    require(set(required).issubset(hashes), 'Prelaunch receipt omits implementation inputs')
    require(hashes[FRAMES[frame]['path']] == FRAMES[frame]['sha256'], 'Wrong official '+frame+' frame bytes')
    require(hashes['experiments/halfduplex-phy/selected/gf180_diff_phy.gds'] == MACRO_GDS
            and hashes['experiments/halfduplex-phy/selected/gf180_diff_phy.lef'] == MACRO_LEF,
            'Wrong compact analog macro bytes')
    require('tools/gf180_regions_flow.py' in command, 'Unexpected implementation driver')
    require(hashes['physical/signoff.sdc'] == SIGNOFF_SDC, 'Timing constraints differ from verified envelope')
    check_hashes(contract['rtl_inputs_sha256'],ROOT)
    check_hashes(contract['other_inputs_sha256'],ROOT)
    require(hashes[relative(Path(contract['_binding']['path']))]==contract['_binding']['sha256'],
            'Prelaunch design contract changed')
    checked = {name: digest for name, digest in hashes.items()}
    check_hashes(checked, ROOT)
    require(bool(resumes) == ('--to' in command),
            'Partial initial run needs continuation receipts; complete run needs none')
    resume_records = []
    for path in resumes:
        record = load(path); resumed = record.get('command', [])
        require_contract_binding(record.get('design_contract'),contract)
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


def check_regions(run, report_path, current_inputs, frame, contract):
    """Recompute placement claims from a complete, final-ODB-bound readout.

    The classifier is replayed against the actual mapped netlist/JSON. Region
    ownership describes flattened shared-logic partitioning, not RTL hierarchy.
    Every original state element remains in its assigned physical rectangle;
    only enumerated implementation support cells may be inserted by P&R.
    """
    import importlib.util
    from collections import Counter
    report = load(report_path)
    require(report.get('schema_version') == 2 and report.get('passed') is True
            and report.get('violations') == [], 'Final region audit has not passed')
    require_contract_binding(report.get('design_contract'),contract)
    cfg = load(run/'resolved.json')
    phase_fields = {'row_phase'} if cfg.get('REGIONS_ROW_PHASE_82') is True else set()
    if cfg.get('REGIONS_BOUNDARY_FILLTIES') is True: phase_fields.add('boundary_taps')
    require(set(report)==({'schema_version','design_contract','critical_inventory','macro_snapshot',
            'input_odb','ownership','region_spec','script_sha256','regions','instances','instance_count',
            'analog_macros','removed_original_instances','rows','classification_counts','region_counts',
            'violations','passed'} | phase_fields), 'Unknown final region audit fields')
    require(report.get('critical_inventory')=={'flip_flops':599,'clock_gates':16,'analog_macros':1},
            'Final region critical inventory differs')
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
    require(ownership.get('schema_version') == 2 and ownership.get('top') == TOP,
            'Unexpected ownership map schema/top')
    require_contract_binding(ownership.get('design_contract'),contract)
    require(set(ownership)=={'schema_version','top','design_contract','clock_inventory','method','method_limits',
            'tie_order','provenance','summary','seed_endpoints','totals','cells'}, 'Unknown ownership fields')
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
    assigned, summary, endpoints = classifier.classify(cells, classifier.liberty_areas(bound.get('liberty')),contract)
    require(top == TOP and assigned == ownership['cells'] and summary == ownership['summary']
            and endpoints == ownership['seed_endpoints'], 'Ownership classifier replay differs')
    require(ownership.get('clock_inventory')==mapped_clock_inventory(cells,contract), 'Ownership clock inventory replay differs')
    require(ownership['totals'] == {'cells':len(cells), 'assigned':len(assigned),
            'unassigned':0, 'flip_flops':599, 'clock_gates':16, 'analog_macros':1},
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
                require(item.get('fixed') is True, 'Analog macro is not fixed')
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
    placement=cfg['MACROS'][contract['macro']['cell']]['instances'][contract['macro']['instance_name']]
    orient={'N':'R0','FN':'MY','S':'R180','FS':'MX'}
    require(placement['orientation'] in orient, 'Unreviewed rotated macro orientation')
    x,y=map(float,placement['location']);expected_box=[x,y,x+140,y+67]
    require(all(abs(a-b)<1e-7 for a,b in zip(macros[0]['bbox_um'],expected_box)), 'Analog macro moved or resized')
    require(report['macro_snapshot']==[{'name':'phy','master':'gf180_diff_phy','bbox_um':macros[0]['bbox_um'],
            'orientation':orient[placement['orientation']],'fixed':True}], 'Fixed macro snapshot differs from resolved geometry')
    require(all(counts[name] > 0 for name in expected), 'A functional region is empty')
    ff = [n for n,c in original.items() if re.search(r'__dff',c['type'])]
    gates = [n for n,c in original.items() if re.search(r'__icgtp',c['type'])]
    require(len(ff) == 599 and len(gates) == 16 and set(ff+gates).issubset(actual),
            'Final region inventory lost sequential logic or clock gates')
    files = {relative(p):sha(p) for p in [report_path,*paths.values(),*bound.values()]
             if p.resolve().is_relative_to(ROOT)}
    return {'passed':True, 'report':relative(report_path), 'report_sha256':sha(report_path),
        'final_odb_sha256':sha(paths['input_odb']), 'classifier_replayed':True,
        'digital_regions':7, 'functional_regions':6, 'functional_cells_by_region':dict(sorted(counts.items())),
        'inserted_support_by_class':dict(sorted(support.items())), 'physical_instances':len(instances),
        'removed_combinational_or_tie_cells':len(missing), 'clocked_FFs':599, 'native_ICGs':16,
        'analog_macros':macros, 'files_sha256':files,
        'scope':'Actual final-database placement containment and mapped-netlist ownership; routing, clocks and power can cross region boundaries.'}


def check_final_lvs_bindings(run, candidate, source_pnl, summary, contract):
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
    fixed = [candidate/'gds'/(TOP+'.gds'), ROOT/'tools/run_eda.py', ROOT/'scripts/verify_halfduplex_integrated.py',
             Path(contract['_binding']['path']),ROOT/'scripts/halfduplex_checks.py',ROOT/'tools/design_contract.py',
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




def check_local_routing_capacity(run,config,contract,current_inputs):
    """Replay exact native local routing-capacity settings and process coverage."""
    from design_contract import validate_local_capacity_receipts, counter_m2_enabled
    counter=counter_m2_enabled(config)
    result=validate_local_capacity_receipts(run,config,contract,resolve_path=actual_path)
    require(isinstance(result,dict) and set(result)=={'passed','enabled','settings','stages','files_sha256'}
            and result.get('passed') is True and type(result.get('enabled')) is bool,
            'Unknown local routing-capacity validation schema')
    setting=config.get('REGIONS_LOCAL_METAL2_ADJUSTMENT')
    if not result['enabled']:
        require(not counter and setting in (None,[]) and result['settings'] is None and result['stages']==[]
                and result['files_sha256']=={}, 'Disabled local routing mode contains active evidence/settings')
        return result
    if counter:
        require(setting is None and config.get('REGIONS_ROUTING_METAL3_ADJUSTMENT') is None
                and result['settings']=={'profile':'counter_metal2_reserve_10pct',
                    'layer':'Metal2','bbox_um':[243.6,126,260.4,142.8],
                    'adjustment':0.10,'global_layer_adjustments':[0,0,0,0,0]},
                'Counter Metal2 receipt differs from the exact reviewed profile')
    else:
        require(isinstance(setting,list) and len(setting)==5
                and setting[:4]==[100,215.6,185.36,262.64]
                and type(setting[4]) in (int,float) and setting[4] in (0.05,0.10,0.15),
                'Unreviewed local Metal2 rectangle or adjustment')
        selected_adjustment=setting[4]
        global_adjustments=[float(x) for x in config['GRT_LAYER_ADJUSTMENTS']]
        require(global_adjustments==[0,0.10,0.07,0,0], 'Local adjustment changed reviewed global layer settings')
        require(result['settings']=={'layer':'Metal2','bbox_um':[100,215.6,185.36,262.64],
                'adjustment':selected_adjustment,'global_layer_adjustments':global_adjustments},
                'Local-capacity receipt differs from exact reviewed settings')
    required_ids={'OpenROAD.GlobalRouting','OpenROAD.RepairDesignPostGRT','OpenROAD.DiodeInsertion',
                  'OpenROAD.ResizerTimingPostGRT','OpenROAD.DetailedRouting'}
    stages=result['stages']
    require(isinstance(stages,list) and len(stages)==len(required_ids)
            and all(isinstance(row,dict) and set(row)=={'step_id','receipt'} for row in stages)
            and {row['step_id'] for row in stages}==required_ids,
            'Local routing adjustment lacks exact process coverage or reached a forbidden stage')
    files=result['files_sha256'];checked=bound_hashes(files)
    require(all(not Path(name).is_absolute() and actual_path(name).resolve().is_relative_to(ROOT)
                for name in files), 'Local-capacity proof files must be repository-local')
    for row in stages:
        binding=row['receipt']
        require(isinstance(binding,dict) and set(binding)=={'path','sha256'},
                'Unknown local-capacity receipt binding')
        path=actual_path(binding['path']).resolve()
        require(path.is_relative_to(run) and checked.get(str(path))==binding['sha256']==sha(path),
                'Local-capacity stage receipt is detached or unarchived')
    for name in ['tools/design_contract.py','tools/gf180_regions_flow.py']:
        require(current_inputs.get(name)==sha(ROOT/name)
                and checked.get(str((ROOT/name).resolve()))==sha(ROOT/name),
                'Local routing hook/validator was not bound before implementation: '+name)
    return result


def check_post_grt_repair(run,config,contract,current_inputs):
    """Validate the guarded placement-RC optimization and restored full routing.

    Placement parasitics are only an optimization heuristic during design
    repair. Final global routing and extracted nine-corner signoff remain
    independently mandatory; this receipt grants no timing or fence waiver.
    """
    from design_contract import validate_repair_receipt
    require(config.get('REGIONS_POST_GRT_REPAIR_PLACEMENT_PARASITICS') is True
            and config.get('RUN_POST_GRT_DESIGN_REPAIR') is True,
            'Reviewed post-GRT design-repair activation is missing')
    step=one(run,'*-openroad-repairdesignpostgrt')
    result=validate_repair_receipt(step,config,contract,resolve_path=actual_path)
    require(isinstance(result,dict) and set(result)=={'passed','mode','receipt',
            'files_sha256','library_files_sha256'} and result.get('passed') is True,
            'Unknown or incomplete post-GRT repair validation schema')
    require(result['mode']=='placement_parasitics_during_design_repair_only',
            'Unreviewed post-GRT optimization mode')
    receipt=result['receipt'];expected=step/'functional_repair_receipt.json'
    require(isinstance(receipt,dict) and set(receipt)=={'path','sha256'}
            and actual_path(receipt['path']).resolve()==expected.resolve()
            and receipt['sha256']==sha(expected), 'Detached post-GRT design-repair receipt')
    raw=load(expected)
    sources=[ROOT/'tools/design_contract.py',ROOT/'tools/gf180_regions_flow.py',
             Path(contract['_binding']['path']),step/'config.json',step/'state_in.json',
             step/'functional_/design-repair-guard.tcl',step/'functional_/repair_design_postgrt.tcl',
             step/'functional_/upstream-repair_design_postgrt.tcl']
    sources.extend(step/('functional_/upstream-common-'+name+'.tcl')
                   for name in ['io','resizer','dpl','grt','set_rc','set_routing_layers','set_layer_adjustments'])
    catalogue=actual_path(config['REGIONS_REPAIR_LIBRARY_CATALOGUE'])
    sources.extend(catalogue.parent/name for name in ['catalogue.json','catalogue.tcl','build_catalogue.py','verification.json'])
    require(set(raw['source_files_sha256'])=={relative(path) for path in sources},
            'Repair receipt omits or adds an unexpected executed source')
    from design_contract import REPAIR_CHECK_FLAGS
    require(set(raw['checks'])==set(REPAIR_CHECK_FLAGS)|{'schema_version','original_instances',
            'positive_buffers_added','flip_flops','clock_gates','physical_only_ungrouped_original_count',
            'physical_only_exception_names_file'}, 'Unknown repair-proof result fields')
    completed=step/'state_out.json';state=load(completed)
    require(actual_path(state['odb']).resolve()==actual_path(raw['output_odb']['path']).resolve(),
            'Repair receipt output is detached from the completed native stage')
    files=dict(result['files_sha256']);files[relative(completed)]=sha(completed)
    result=dict(result,files_sha256=files)
    checked=bound_hashes(files)
    require(all(not Path(name).is_absolute() and actual_path(name).resolve().is_relative_to(ROOT)
                for name in files), 'Repair proof files must be portable repository inputs')
    require(checked.get(str(expected.resolve()))==sha(expected), 'Repair receipt is not archived')
    validator=ROOT/'tools/design_contract.py'
    require(current_inputs.get(relative(validator))==sha(validator)
            and checked.get(str(validator.resolve()))==sha(validator),
            'Post-GRT receipt validator was not bound before implementation')
    libraries=bound_hashes(result['library_files_sha256'])
    require(all(Path(name).resolve().is_relative_to((TOOLCHAIN/'pdk').resolve()) for name in libraries),
            'Repair library comparison used unexpected model paths')
    return result



HOLD_POLICY_SOURCES = (
    'tools/post_grt_hold_policy.py', 'tools/post_grt_hold_policy.tcl',
    'tools/read_post_grt_hold_policy.py', 'tools/gf180_regions_flow.py',
    'tools/design_contract.py', 'tools/boundary_taps.py',
    'scripts/audit_halfduplex_candidate.py', 'scripts/package_halfduplex_candidate.py',
)


def check_post_grt_hold_policy(run, config, contract, current_inputs):
    """Replay scoped hold selection and native placement from bound raw evidence.

    The helper recomputes policy reports, actual hold additions and complete
    input/checkpoint/output preservation. Here every accepted file is anchored
    to this completed native stage and to the selected prelaunch source epoch.
    This proof does not replace final routing, extracted timing or layout gates.
    """
    from post_grt_hold_policy import validate_hold_policy_receipt
    require(config.get('REGIONS_POST_GRT_BUF1_HOLD_ONLY') is True,
            'Production two-pin candidate requires reviewed stage45 buf_1 hold selection')
    step = one(run, '*-openroad-resizertimingpostgrt')
    require(step.resolve().is_relative_to(run.resolve()), 'Hold-policy stage escapes selected run')
    result = validate_hold_policy_receipt(step, config, contract, resolve_path=actual_path)
    require(isinstance(result, dict) and set(result) == {
        'passed', 'enabled', 'mode', 'receipt', 'files_sha256', 'library_files_sha256'}
        and result.get('passed') is True and result.get('enabled') is True
        and result.get('mode') == 'buf1_hold_only_native_placement',
        'Unknown, disabled or incomplete stage45 hold-policy validation')
    files = result['files_sha256']
    checked = bound_hashes(files)
    require(len(checked) == len(files), 'Hold-policy archive contains aliased paths')
    for name in files:
        path = actual_path(name).resolve()
        require(not Path(name).is_absolute() and path.is_relative_to(ROOT)
                and relative(path) == name, 'Hold-policy archive path is not canonical repository-local')
    expected = step/'functional_hold_policy_receipt.json'
    binding = result['receipt']
    require(isinstance(binding, dict) and set(binding) == {'path', 'sha256'}
            and actual_path(binding['path']).resolve() == expected.resolve()
            and binding['sha256'] == sha(expected), 'Detached stage45 hold-policy receipt')
    stage_config = load(step/'config.json')
    require(stage_config.get('REGIONS_POST_GRT_BUF1_HOLD_ONLY') is True
            and actual_path(stage_config['DESIGN_CONTRACT']).resolve()
                == Path(contract['_binding']['path']).resolve(),
            'Native stage45 config lacks the selected policy or contract')
    required = [expected, run/'resolved.json', step/'config.json', step/'state_in.json',
        step/'state_out.json', step/'_env.tcl', step/'COMMANDS',
        step/'openroad-resizertimingpostgrt.log',
        step/'functional_/hold-policy/assigned.odb', step/'functional_/hold-policy/assigned.def',
        step/'functional_/hold-policy/before-hold.json', step/'functional_/hold-policy/after-hold.json',
        *[step/('functional_/hold-policy/readback/'+name+'.json')
          for name in ('input', 'assigned', 'output', 'result')],
        Path(contract['_binding']['path'])]
    for state_name in ('state_in.json', 'state_out.json'):
        state = load(step/state_name)
        for view in ('odb', 'def'):
            path = actual_path(state[view]).resolve()
            require(path.is_relative_to(run.resolve()), 'Hold-policy native view escapes selected run')
            required.append(path)
    for name in HOLD_POLICY_SOURCES:
        path = ROOT/name; digest = sha(path)
        require(current_inputs.get(name) == digest
                and contract['other_inputs_sha256'].get(name) == digest,
                'Hold-policy source was not bound in selected contract/prelaunch: '+name)
        required.append(path)
    for path in required:
        require(checked.get(str(path.resolve())) == sha(path),
                'Hold-policy archive omits completed native evidence or source: '+str(path))
    libraries = bound_hashes(result['library_files_sha256'])
    require(all(Path(name).resolve().is_relative_to((TOOLCHAIN/'pdk').resolve()) for name in libraries),
            'Hold-policy library proof used unexpected model paths')
    return result


def check_clock_audit(run,directory,expected,contract):
    """Replay the clock owner's raw-report validator without modifying evidence."""
    import importlib.util
    base=ROOT/'experiments/two-pin-clock';sys.path.insert(0,str(base))
    validator=base/'summarize_audit.py'
    spec=importlib.util.spec_from_file_location('halfduplex_clock_raw_validator',validator)
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    summary=module.summarize(directory,write=False,path_resolver=actual_path)
    require(summary.get('schema_version')==2 and summary.get('qualified') is True
            and summary.get('mode')=='exact_routed_nine_corner_replay', 'Clock audit schema/mode is not qualified')
    require_contract_binding(summary.get('design_contract'),contract)
    require(summary.get('expected_mapping')==contract['expected_mapping']
            and summary.get('design_id')==contract['design_id'], 'Clock audit inventory/design differs')
    require(summary.get('corner_count')==9 and sorted(summary['corners'])==expected,
            'Clock audit must cover the exact nine extracted corners')
    stage=one(run,'*-openroad-stapostpnr')
    require(actual_path(summary['source_stage']).resolve()==stage.resolve()
            and summary['source_state']==load(stage/'state_in.json'), 'Clock replay is not this run final extracted state')
    before=load(directory/'input-hashes.json');checked=bound_hashes(before)
    for path in [stage/'state_in.json',stage/'config.json',stage/'state_out.json',
                 Path(contract['_binding']['path']),ROOT/'tools/design_contract.py',
                 base/'run_audit.py',base/'clock_common.py',base/'audit_body.tcl',validator]:
        require(checked.get(str(path.resolve()))==sha(path), 'Clock replay omitted exact input: '+str(path))
    serial=summary.get('registered_serial_origin',{})
    require(all(serial.get(k) is True for k in ['proved','native_FF_source','positive_buffers_and_aliases_only'])
            and serial.get('phy_din',{}).get('pin')=='phy/din'
            and serial.get('tx_monitor',{}).get('port')=='uo_out[6]',
            'Final serial output lost its native-FF-only source proof')
    catalogue=summary.get('cell_catalogue',{})
    require(isinstance(catalogue,dict) and set(catalogue)=={'path','sha256'},
            'Clock/serial audit lacks the reviewed cell-function catalogue')
    catalogue_path=actual_path(catalogue['path']).resolve()
    require(catalogue_path.is_relative_to(ROOT) and catalogue['sha256']==sha(catalogue_path)
            and contract['other_inputs_sha256'].get(relative(catalogue_path))==sha(catalogue_path)
            and checked.get(str(catalogue_path))==sha(catalogue_path),
            'Clock/serial catalogue is not current, contract-bound and runtime-bound')
    rx_state_count=sum(q.startswith('core.rx.') for q in contract['state_regions'])
    require(rx_state_count>0, 'Missing independently inventoried RX state')
    exact={'ICGs':16,'clocked_FFs':599,'dynamic_ICG_enable_checks':15,
           'constant_enabled_ICG_setup_hold_inapplicable':1,'FF_pulse_check_count':1198,
           'FF_pulse_pin_count':599,'targeted_ICG_pulse_check_count':16,'clockgate_or_pulse_violations':0,
           'dynamic_RX_reset_pin_count':rx_state_count,'dynamic_RX_recovery_checks':rx_state_count,
           'dynamic_RX_removal_checks':rx_state_count,'reset_recovery_removal_violations':0}
    for corner,row in summary['corners'].items():
        require(all(row.get(k)==v for k,v in exact.items()), 'Clock coverage differs at '+corner)
        require(all(type(row.get(k)) in (int,float) and math.isfinite(row[k]) and row[k]>=0
                    for k in ['worst_RX_recovery_slack_ns','worst_RX_removal_slack_ns']),
                'Dynamic RX reset recovery/removal is unqualified at '+corner)
        require(all(row.get(k) is True for k in ['all_TE_native_zero','constant_enabled_ICGs_native_high',
                'clock_actual_is_propagated','all_ICG_CLK_Q_edges_traced',
                'all_unconstrained_endpoints_in_existing_async_interface']), 'Incomplete clock coverage at '+corner)
    topology=load(directory/'gate-topology.json')
    require(topology.get('schema_version')==2 and topology.get('always_gate_fanout')==319,
            'Clock audit lost exact balancing-gate membership')
    return {'passed':True,'summary':relative(directory/'summary.json'),
            'summary_sha256':sha(directory/'summary.json'),'input_sha256':before,
            'registered_serial_origin':serial,'dynamic_RX_state_count':rx_state_count,
            'cell_catalogue':catalogue,
            'raw_reports_revalidated_without_writes':True,'validator':relative(validator),'validator_sha256':sha(validator),
            'report_sha256':{str(path.relative_to(directory)):sha(path) for path in directory.rglob('*')
                             if path.is_file() and path.suffix in ['.rpt','.json','.tcl','.log']}}


def check_analog(contract):
    """Use the analog owner's exact fresh matrix validator, never legacy60-case data."""
    import importlib.util
    package=ROOT/'experiments/halfduplex-phy'
    manifest=load(package/'manifest.json')
    require(manifest.get('schema')==1 and manifest.get('kind')=='gf180_halfduplex_phy', 'Unknown half-duplex analog manifest schema')
    check_hashes(manifest['files_sha256'],package)
    require(manifest.get('selected_macro_um')==[140,67]
            and manifest.get('device_counts')==contract['macro']['device_counts'],
            'Analog package dimensions/device inventory differ')
    require(sha(package/'selected/gf180_diff_phy.gds')==MACRO_GDS
            and sha(package/'selected/gf180_diff_phy.lef')==MACRO_LEF, 'Selected two-pin macro changed')
    verification=load(package/'evidence/verification.json')
    require(verification.get('passed') is True and verification.get('devices')==39
            and verification.get('drc_errors')==0 and verification.get('macro_um')==[140,67],
            'Two-pin exact-GDS DRC/LVS evidence incomplete')
    require(verification['gds_sha256']==MACRO_GDS and verification['lef_sha256']==MACRO_LEF
            and verification['pex_sha256']==MACRO_PEX
            and verification['reference_spice_sha256']==sha(ROOT/contract['macro']['reference_spice']),
            'Two-pin analog source/extraction changed')
    validator=package/'check_package.py'
    require(manifest['files_sha256'].get('check_package.py')==sha(validator),
            'Authoritative analog validator is not manifest-bound')
    sys.path.insert(0,str(package))
    spec=importlib.util.spec_from_file_location('halfduplex_analog_release_validator',validator)
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    require(callable(getattr(module,'validate',None)), 'Final analog validation API is not available')
    result=module.validate(require_electrical=True,verify_local_waves=True,verify_models=True)
    require(isinstance(result,dict) and result.get('passed') is True
            and isinstance(result.get('measurements'),dict) and result['measurements'],
            'Fresh half-duplex analog matrices/guard measurements incomplete')
    require(result.get('electrical_complete') is True and result.get('current_models_checked') is True
            and result.get('wave_hash_verification')=='rehash_of_local_raw_waveforms'
            and result.get('local_waveforms_verified')==420, 'Local analog waveform/model verification incomplete')
    require({k:v['cases'] for k,v in result['measurements'].items()}==
            {'transient-pex':60,'transient-pex-selfecho':60,'transient-schematic':300},
            'Missing or extra mandatory analog matrix')
    negative=result.get('negative_control_validation')
    require(isinstance(negative,dict) and negative.get('cases')==1
            and negative.get('checked_bit_decisions')==120 and negative.get('local_passes')==60
            and negative.get('remote_expected_failures')==60
            and negative.get('underlying_result_passed') is False
            and negative.get('additional_to_420_mandatory_runs') is True,
            'Remote-continuity negative control lost its expected-failure meaning')
    guards=result.get('continuous_guard_validation')
    require(isinstance(guards,dict) and set(guards)=={'transient-pex','transient-pex-selfecho'},
            'Continuous direction-guard evidence is incomplete')
    for label,row in guards.items():
        require(row.get('passed') is True and row.get('continuous_high_threshold')==0.8
                and row.get('minimum_receiver_output_fraction_VDD_during_all_direction_guards',0)>=0.8
                and len(row.get('waveform_sha256',{}))==60,
                'Continuous receiver-idle guard criterion failed: '+label)
    for name in ['check_package.py','analyze_guards.py','evidence/continuous-guard-readback.json',
                 'evidence/transient-negative-open-peer/executed_test_script.py',
                 'evidence/transient-negative-open-peer/reproduce.py']:
        require(manifest['files_sha256'].get(name)==sha(package/name),
                'Analog evidence producer/proof is not manifest-bound: '+name)
    files={relative(package/name):digest for name,digest in manifest['files_sha256'].items()}
    files[relative(package/'manifest.json')]=sha(package/'manifest.json')
    return {'passed':True,'macro_um':[140,67],'devices':39,'gds_sha256':MACRO_GDS,
            'lef_sha256':MACRO_LEF,'pex_sha256':MACRO_PEX,'measurements':result['measurements'],
            'continuous_guard_validation':guards,'negative_control_validation':negative,
            'validation':result,'files_sha256':files,
            'limitations':['Standalone full-deck density findings are disclosed; final filled whole-tile official precheck is independently required.',
                           'Extracted macro RC/loaded paired tests do not establish full-chip coupling, silicon mismatch, post-fill RC or hardware qualification.']}



def check_drt_mixed_attempts(step,log,args,commands,short_retries=False,short_retry_count=2):
    """Replay the selected finite ordinary retry schedule, then native antenna64."""
    import re,shlex,json
    require(type(short_retries) is bool,'Short retry selector must be boolean')
    require(type(short_retry_count) is int and 2<=short_retry_count<=6,
            'Short retry count must be an integer from2 through6')
    require(short_retries or short_retry_count==2,'Nondefault short retry count requires short mode')
    ordinary=([(f'drc-retry-{i}',24) for i in range(1,short_retry_count+1)]
              +[(f'drc-retry-{short_retry_count+1}',64)]
              if short_retries else [('drc-retry',64)])
    ordinary_ids={ident for ident,limit in ordinary}
    records=[];active=None;pending_reset=None;resets=[]
    ident="("+"|".join(re.escape(i) for i in ["0",*sorted(ordinary_ids),"1","2","3"])+")"
    begin=re.compile(r"^DRT_MIXED_BEGIN id="+ident+r" limit=(24|64)$")
    end=re.compile(r"^DRT_MIXED_END id="+ident+r" limit=(24|64) drc=([0-9]+)$")
    reset_ident="("+"|".join(re.escape(i) for i in sorted(ordinary_ids))+")"
    reset_begin=re.compile(r"^DRT_MIXED_RESET_BEGIN id="+reset_ident+r"$")
    reset_end=re.compile(r"^DRT_MIXED_RESET_END id="+reset_ident+r"$")
    for line in log.splitlines():
        b=begin.fullmatch(line);e=end.fullmatch(line)
        rb=reset_begin.fullmatch(line);re_=reset_end.fullmatch(line)
        if rb:
            index=len(records)-1
            require(active is None and pending_reset is None and 0<=index<len(ordinary)
                    and [v['id'] for v in records]==['0']+[v[0] for v in ordinary[:index]]
                    and records[-1]['drc']>0 and rb[1]==ordinary[index][0],
                    'Reset lacks the exact positive predecessor or repeats/skips an ordinary call')
            pending_reset={'id':rb[1],'phase':1}
        elif line.startswith('+ pin_access'):
            require(active is None and pending_reset is not None and pending_reset['phase']==1
                    and shlex.split(line[2:])==['pin_access','-verbose','1'],
                    'Unexpected/missing/changed public pin-access reset')
            pending_reset['phase']=2
        elif re_:
            require(active is None and pending_reset is not None and pending_reset['phase']==2
                    and re_[1]==pending_reset['id'],
                    'DRC reset lacks one matching normally returned public call')
            pending_reset['phase']=3
        elif b:
            require(active is None,'Nested mixed routing attempt')
            if b[1] in ordinary_ids:
                require(pending_reset is not None and pending_reset['phase']==3
                        and pending_reset['id']==b[1],
                        'Ordinary DRC retry lacks its completed pin-access reset')
                resets.append(b[1]);pending_reset=None
            else:
                require(pending_reset is None,'DRC reset/route ordering differs')
            active={'id':b[1],'end_iter':int(b[2]),'call':None,'completed':0}
        elif line.startswith('+ detailed_route '):
            require(active is not None and active['call'] is None,'Unobserved/duplicate mixed route call')
            active['call']=shlex.split(line[2:])
        elif '[INFO DRT-0198] Complete detail routing.' in line:
            require(active is not None and active['call'] is not None,'Unobserved native route completion')
            active['completed']+=1
        elif e:
            require(active is not None and active['call'] is not None and active['completed']==1,
                    'Mixed routing lacks one normal native completion')
            require(e[1]==active['id'] and int(e[2])==active['end_iter'],'Mixed completion identifies another call')
            active['drc']=int(e[3]);records.append(active);active=None
        elif line.startswith('DRT_MIXED_'):
            require(False,'Malformed mixed routing observation')
    require(active is None and pending_reset is None and records
            and len(records)<=4+len(ordinary),'Incomplete/extra mixed routing attempts')
    require(records[0]['id']=='0','Missing mixed initial attempt')
    expected=['0'];previous=records[0]
    for ident,limit in ordinary:
        if previous['drc']==0:break
        index=len(expected)
        require(index<len(records) and records[index]['id']==ident,
                'Missing required ordinary retry before antenna phase')
        expected.append(ident);previous=records[index]
    require(resets==expected[1:],'Missing/incomplete/spurious ordinary DRC reset')
    remaining=len(records)-len(expected)
    require(0<=remaining<=3,'Mixed antenna attempt count differs')
    expected += [str(i) for i in range(1,remaining+1)]
    require([v['id'] for v in records]==expected,'Mixed conditional retry/antenna chronology differs')
    files=[];ordered=[]
    for row in records:
        ident=row['id'];limit=24 if ident=='0' else dict(ordinary).get(ident,64)
        expected_args=args.copy();expected_args[2]=str(limit)
        report=step/('drt-run-'+ident)/(TOP+'.drc')
        require(row['end_iter']==limit and row['call'][:-1]==expected_args+['-output_drc']
                and actual_path(row['call'][-1]).resolve()==report.resolve(),
                'Mixed native arguments/output budget differ')
        require(report.is_file(),'Missing mixed per-attempt DRC')
        # Fail closed if the native marker archive was category-truncated.
        count=sum(line.startswith('violation type:') for line in report.read_text().splitlines())
        require(count==row['drc'],'Native count/report differs or marker archive truncated')
        checkpoint=report.with_suffix('.odb')
        require(checkpoint.is_file(),'Missing mixed per-attempt ODB')
        files += [p for p in report.parent.iterdir() if p.is_file()]
        ordered.append({'id':ident,'end_iter':limit,'drc':row['drc'],
                        'arguments':row['call'],'drc_path':relative(report),'odb_path':relative(checkpoint)})
    directories=sorted(p.name for p in step.glob('drt-run-*') if p.is_dir())
    require(directories==sorted('drt-run-'+v for v in expected),'Unexpected/reused routing attempt directory')
    require(records[-1]['drc']==0,'Final mixed native DRC is nonzero')
    final_report=step/(TOP+'.drc')
    require(sha(final_report)==sha(actual_path(ordered[-1]['drc_path'])),'Final DRC alias differs from last native call')
    files.append(final_report)
    metrics=step/'or_metrics_out.json'
    command=commands[0]
    require(command.count('-metrics')==1 and actual_path(command[command.index('-metrics')+1]).resolve()==metrics.resolve(),
            'Raw mixed metrics detached from native command')
    require(metrics.read_text().lstrip().startswith('{'),'Raw native metrics must be a JSON object')
    pairs=json.loads(metrics.read_text(),object_pairs_hook=lambda pairs:pairs)
    require(isinstance(pairs,list) and all(isinstance(v,(list,tuple)) and len(v)==2 and isinstance(v[0],str) for v in pairs),
            'Native metrics must be an ordered JSON object')
    counts=[v for k,v in pairs if k=='route__drc_errors']
    require(all(type(v) is int for v in counts) and counts==[v['drc'] for v in records],
            'Raw native per-call DRC metrics differ')
    files.append(metrics)
    result={'enabled':True,'initial_end_iter':24,
            'antenna_end_iter':64,'antenna_attempt_limit':3,'nonantenna_retry_limit':len(ordinary),
            'maximum_native_calls':4+len(ordinary),
            'maximum_schedule_entries':25+sum(limit+1 for ident,limit in ordinary)+3*65,
            'attempts':ordered}
    if short_retries:
        result['short_retries']=True
        if short_retry_count!=2:result['short_retry_count']=short_retry_count
        result['final_retry_end_iter']=64
        result['ordinary_retry_schedule']=[{'id':ident,'end_iter':limit} for ident,limit in ordinary]
        result['ordinary_retry_resets']={'observed_ids':resets,'command':['pin_access','-verbose','1'],
             'native_regression_sha256':'8935b2d42653f43e2ae8b8d6b4675a24a3c16f9faadfaa501c6f4f24db649259'}
    else:
        result['retry_end_iter']=64
        result['ordinary_retry_reset']={'observed':bool(resets),'command':['pin_access','-verbose','1'],
             'native_regression_sha256':'8935b2d42653f43e2ae8b8d6b4675a24a3c16f9faadfaa501c6f4f24db649259'}
    return result,files


def check_drt_or_k1(run,config,contract,current_inputs,prelaunch=None):
    """Replay selected k1 mode from existing native files; no producer receipt."""
    enabled=config.get('REGIONS_DRT_OR_K1',False)
    require(type(enabled) is bool,'DRT ordering selector must be boolean')
    seed43=config.get('REGIONS_DRT_SEED43',False)
    require(type(seed43) is bool and (not seed43 or enabled),'Seed43 requires a boolean selector and native k1')
    seed=43 if seed43 else 42
    if prelaunch is not None and (seed43 or 'REGIONS_DRT_SEED43' in config):
        selected=prelaunch.get('selected_config')
        configs=[v for v in prelaunch.get('command',[]) if isinstance(v,str)
                 and v.endswith('.json') and Path(v).parts[:1]==('physical',)]
        require(len(configs)==1 and selected==configs[0] and '..' not in Path(selected).parts
                and not Path(selected).is_absolute(),'DRT selected config is not the original command config')
        selected_path=ROOT/selected
        require(current_inputs.get(selected)==prelaunch.get('inputs_sha256',{}).get(selected)==sha(selected_path),
                'DRT selected config changed from original prelaunch')
        selected_seed43=load(selected_path).get('REGIONS_DRT_SEED43',False)
        require(type(selected_seed43) is bool and selected_seed43 is seed43,
                'DRT selected/resolved seed43 differs')
    else:
        require(not seed43,'Seed43 requires original prelaunch/selected config binding')
    mixed=config.get('REGIONS_DRT_INITIAL24_RETRY64',False)
    require(type(mixed) is bool and (not mixed or enabled),'Mixed routing selector requires native k1')
    short=config.get('REGIONS_DRT_SHORT_RETRIES',False)
    require(type(short) is bool and (not short or mixed),'Short retries require mixed routing')
    short_count=config.get('REGIONS_DRT_SHORT_RETRY_COUNT',2)
    require(type(short_count) is int and 2<=short_count<=6,
            'Short retry count must be an integer from2 through6')
    require(short or short_count==2,'Nondefault short retry count requires short mode')
    if not enabled:
        return {'enabled':False,'or_k':None,'files_sha256':{}}
    import ast,shlex
    sources=[ROOT/n for n in ('tools/gf180_regions_flow.py','scripts/audit_halfduplex_candidate.py','scripts/package_halfduplex_candidate.py')]
    for source in sources:
        require(current_inputs.get(relative(source))==contract['other_inputs_sha256'].get(relative(source))==sha(source),'DRT ordering source unbound')
    step=one(run,'*-openroad-detailedrouting')
    stage=load(step/'config.json')
    stage_seed43=stage.get('REGIONS_DRT_SEED43',False)
    require(type(stage_seed43) is bool and stage_seed43 is seed43,'DRT native/resolved seed43 differs')
    env_rows=[line for line in (step/'_env.tcl').read_text().splitlines()
              if '::env(REGIONS_DRT_SEED43)' in line]
    require(env_rows==['set ::env(REGIONS_DRT_SEED43) 1'] if seed43
            else env_rows in ([],['set ::env(REGIONS_DRT_SEED43) 0']),
            'DRT native seed43 environment differs or is duplicated')
    if mixed:require(stage.get('REGIONS_DRT_INITIAL24_RETRY64') is True,'Mixed selector missing/false in native stage config')
    if short:require(stage.get('REGIONS_DRT_SHORT_RETRIES') is True,'Short selector missing/false in native stage config')
    stage_count=stage.get('REGIONS_DRT_SHORT_RETRY_COUNT',2)
    require(type(stage_count) is int and stage_count==short_count,
            'Short retry count missing or differs in native stage config')
    for key,value in stage.items():
        if key!='meta':require(key in config and value==config[key],'DRT native/resolved config differs: '+key)
    require(stage['REGIONS_DRT_OR_K1'] is True and stage['DRT_OPT_ITERS']==64 and stage['DRT_ANTENNA_REPAIR_ITERS']==3 and stage['GRT_ALLOW_CONGESTION'] is False,'DRT native limits differ')
    native=step/'functional_/upstream-drt.tcl';generated=step/'functional_/drt.tcl'
    digest='e7e4e4984dff976e96fdf42561b185000bc2a9a3a21553b9bc781cfaef94447f'
    require(sha(native)==digest,'Pinned DRT source differs')
    source_hash_line=(step/'functional_/UPSTREAM.sha256').read_text().strip().split(None,1)
    require(len(source_hash_line)==2 and source_hash_line[0]==digest and sha(actual_path(source_hash_line[1]))==digest,'Actual upstream DRT source binding differs')
    tree=ast.parse(sources[0].read_text());constants={}
    for node in tree.body:
        if isinstance(node,ast.Assign):
            for name in node.targets:
                if isinstance(name,ast.Name) and name.id in ('NATIVE_ANTENNA_TCL','DRT_UPSTREAM_SHA256','DRT_MIXED_INITIAL_CALL','DRT_MIXED_INITIAL_REPLACEMENT','DRT_SHORT_INITIAL_REPLACEMENT'):
                    constants[name.id]=ast.literal_eval(node.value)
    require(constants['DRT_UPSTREAM_SHA256']==digest,'Flow DRT source guard differs')
    expected=native.read_text().replace('lappend drt_args -or_seed 42','lappend drt_args -or_seed 42\nlappend drt_args -or_k 1')
    if mixed:
        initial=constants['DRT_MIXED_INITIAL_CALL']+'\n\nincr i'
        require(expected.count(initial)==1,'Mixed initial-call anchor differs')
        replacement=constants['DRT_SHORT_INITIAL_REPLACEMENT' if short else 'DRT_MIXED_INITIAL_REPLACEMENT']
        if short and short_count!=2:
            short_ids=[f'drc-retry-{i}' for i in range(1,short_count+1)]
            last=f'drc-retry-{short_count+1}'
            schedule=[(ident,24) for ident in short_ids]+[(last,64)]
            changes=[
                ('# Bounded short-search policy: initial24, positive-only ordinary24/24/64, native antenna64.',
                 f'# Bounded short-search policy: initial24, positive-only ordinary24 x{short_count} then64, native antenna64.'),
                ('if {$i ni {0 drc-retry-1 drc-retry-2 drc-retry-3 1 2 3}',
                 'if {$i ni {0 '+' '.join(short_ids+[last])+' 1 2 3}'),
                ('if {$i in {0 drc-retry-1 drc-retry-2}}',
                 'if {$i in {0 '+' '.join(short_ids)+'}}'),
                ('foreach {mixed_retry_id mixed_retry_limit} {drc-retry-1 24 drc-retry-2 24 drc-retry-3 64}',
                 'foreach {mixed_retry_id mixed_retry_limit} {'+' '.join(f'{ident} {limit}' for ident,limit in schedule)+'}'),
            ]
            for before,after in changes:
                require(replacement.count(before)==1,'Pinned short retry template anchor differs')
                replacement=replacement.replace(before,after)
        expected=expected.replace(initial,replacement+'\n\nincr i')
    if seed43:
        require(expected.count('lappend drt_args -or_seed 42')==1,'DRT seed42 anchor differs')
        expected=expected.replace('lappend drt_args -or_seed 42','lappend drt_args -or_seed 43')
    expected=constants['NATIVE_ANTENNA_TCL']+'\n'+expected.replace('[log_cmd repair_antennas {*}$arg_list]','[log_cmd functional_repair_antennas {*}$arg_list]')
    from design_contract import counter_m2_enabled, validate_local_capacity_stage, inject_local_capacity_script
    local_files={}
    if counter_m2_enabled(config):
        local_stage,local_files=validate_local_capacity_stage(step,config,contract,
                                                            resolve_path=actual_path,require_state_out=True)
        require(local_stage['step_id']=='OpenROAD.DetailedRouting','Counter DRT local stage differs')
        folder=step/'functional_'/'local-capacity'
        require((folder/'core.tcl').read_text()==expected,'Counter DRT inner native script differs')
        expected=inject_local_capacity_script(expected,'/work/'+relative(folder/'hook.tcl'))
    require(generated.read_text()==expected,'Generated DRT has an unrelated change')
    commands=[shlex.split(line) for line in (step/'COMMANDS').read_text().splitlines() if line.strip()]
    require(len(commands)==1 and commands[0][0]=='openroad' and actual_path(commands[0][-1]).resolve()==generated.resolve(),'Native DRT invocation differs')
    log_path=step/'openroad-detailedrouting.log';log=log_path.read_text()
    require('[ERROR ' not in log,'Native DRT error')
    calls=[shlex.split(line[2:]) for line in log.splitlines() if line.startswith('+ detailed_route ')]
    require(1<=len(calls)<=(short_count+5 if short else 5 if mixed else 4),'Missing/extra native DRT invocations')
    args=['detailed_route','-droute_end_iter','64','-or_seed',str(seed),'-or_k','1','-verbose','1']
    report_step=stage.get('DRT_SAVE_DRC_REPORT_ITERS')
    if report_step is not None:args+=['-drc_report_iter_step',str(report_step)]
    elif stage['DRT_SAVE_SNAPSHOTS']:args+=['-drc_report_iter_step','1']
    mixed_result=None;mixed_files=[]
    if mixed:
        mixed_result,mixed_files=check_drt_mixed_attempts(step,log,args,commands,short,short_count)
    else:
        require('DRT_MIXED_' not in log,'Disabled mixed routing has runtime evidence')
        for i,call in enumerate(calls):
            require(call[:-1]==args+['-output_drc'] and actual_path(call[-1]).resolve()==(step/('drt-run-'+str(i))/(TOP+'.drc')).resolve(),'Native DRT arguments/output scope differs')
    state_in=load(step/'state_in.json');state_out=load(step/'state_out.json')
    require(state_out['metrics'].get('route__drc_errors')==0,'Completed native DRT is nonzero/incomplete')
    for kind in ('odb','def'):
        require(actual_path(state_out[kind]).resolve()==(step/(TOP+'.'+kind)).resolve(),'Completed DRT view is detached from selected stage')
    files=[*sources,run/'resolved.json',step/'config.json',step/'state_in.json',step/'state_out.json',step/'_env.tcl',step/'COMMANDS',log_path,native,generated,step/'functional_/UPSTREAM.sha256']
    for state in (state_in,state_out):
        for kind in ('odb','def'):files.append(actual_path(state[kind]))
    files.extend(actual_path(name) for name in local_files)
    if mixed:files.extend(mixed_files)
    else:
        for i in range(len(calls)):files.append(step/('drt-run-'+str(i))/(TOP+'.drc'))
    result={'enabled':True,'or_k':1,'seed':seed,'native_invocations':len(calls),'files_sha256':{relative(p):sha(p) for p in files}}
    if mixed:result['mixed_budget']=mixed_result
    return result


def validate_halfduplex_fill(official_report,export,final_gds,supplemental_report=None,chain_proof=None,frame='1x2'):
    require(frame=='1x2','Two-pin release requires the official1x2 frame')
    require(supplemental_report is None and chain_proof is None,
            'Custom supplemental COMP geometry is not reviewed for this two-pin candidate')
    # Official additive-only validation still proves geometry,labels,bbox and
    # exact fill algorithm. The old four-pin residual-marker exception is absent.
    from audit_regions_candidate import validate_regions_fill
    return validate_regions_fill(official_report,export,final_gds,None,None,frame)


def audit(run, candidate, receipt, resumes, clock_audit, region_audit, check_only=False, official_fill=None, supplemental_fill=None, fill_chain_proof=None, design_contract=None, rtl_summary=None, mapped_summary=None):
    contract=reviewed_contract(design_contract)
    require(rtl_summary is not None and mapped_summary is not None, 'Fresh RTL and actual mapped test summaries are required')
    require(run.is_relative_to(ROOT) and candidate.is_relative_to(ROOT/'build'), 'Use run inside repo and a candidate inside build')
    require(candidate.is_dir(), 'Candidate does not exist; complete routing/export first')
    out = candidate/'physical-audit'
    require(check_only or not out.exists(), 'Refusing to overwrite candidate physical audit')
    config = load(run / 'resolved.json')
    require(config.get('REGIONS_BOUNDARY_FILLTIES') is True, 'Production half-duplex requires native boundary taps and complete final digital-MV coverage')
    frame = selected_frame(config)
    require(frame=='1x2', 'Two-pin release must remain1x2')
    require(actual_path(config['DESIGN_CONTRACT']).resolve()==Path(contract['_binding']['path']).resolve(),
            'Resolved flow design contract differs')
    validate_config_rtl(contract,[actual_path(p) for p in config['VERILOG_FILES']])
    snap, current_inputs, input_exceptions, resume_records = input_receipts(run, receipt, resumes, frame, contract)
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
    metadata=load(candidate/'info.yaml');validate_metadata(metadata)
    info=metadata['project']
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
    require(export.get('design_contract_sha256')==contract['_binding']['sha256'], 'Export design contract differs')
    require(export.get('analog_pins')==2 and export.get('two_pin_connections_verified') is True
            and export.get('inputs_unchanged') is True, 'Two-pin export interface/input proof incomplete')
    metadata_source=ROOT/'physical/info_2pin.json'
    require(export.get('metadata_source_sha256')==sha(metadata_source)
            and metadata==load(metadata_source), 'Export metadata differs from reviewed two-pin source')
    export_inputs=bound_hashes(export['inputs_sha256'])
    for path in [source_gds,source_lef,source_pnl,Path(contract['_binding']['path']),metadata_source,
                 ROOT/'src/project.v',ROOT/'rtl/gf180_diff_phy_blackbox.v',
                 ROOT/'scripts/export_halfduplex_candidate.py',ROOT/'scripts/halfduplex_checks.py',
                 ROOT/'tools/design_contract.py',ROOT/FRAMES[frame]['path']]:
        require(export_inputs.get(str(path.resolve()))==sha(path), 'Export omitted exact input: '+str(path))
    require(export.get('export_script_sha256')==sha(ROOT/'scripts/export_halfduplex_candidate.py'),
            'Export script provenance differs')
    require(sha(candidate/'src/project.v')==sha(ROOT/'src/project.v')
            and export_inputs.get(str((ROOT/'src/project.v').resolve()))==sha(candidate/'src/project.v'),
            'Candidate public blackbox differs from the exact export-bound source')
    require(local_path(export['run']).resolve() == run and export['frame'] == frame and export['frame_sha256'] == FRAMES[frame]['sha256'], 'Export run/frame mismatch')
    require((candidate/'gds'/(TOP+'.v')).read_text() == source_pnl.read_text()+'\n'+(ROOT/'rtl/gf180_diff_phy_blackbox.v').read_text(), 'Candidate netlist differs from actual routed powered netlist')
    require(export['source_gds_sha256'] == sha(source_gds)
            and export['conductive_geometry_unchanged'] is True and export['changed_layers'] == []
            and export.get('labels_unchanged') is True and export.get('bbox_unchanged') is True,
            'Export/source geometry, labels or tile bounds proof mismatch')
    require(export.get('source_lef_sha256') == sha(source_lef)
            and export.get('lef_sha256') == sha(candidate/'lef'/(TOP+'.lef')),
            'Exported LEF is stale or detached from the selected Magic view')
    fill_path = official_fill or candidate / 'gds' / (TOP + '-comp-fill') / 'summary.json'
    fill_chain = validate_halfduplex_fill(fill_path,export,gds,supplemental_fill,fill_chain_proof,frame)
    lvs_path = candidate / 'verification/summary.json'; lvs = load(lvs_path)
    require(lvs.get('design_contract_sha256')==contract['_binding']['sha256'], 'Final LVS contract differs')
    require(lvs['passed'] is True and lvs['gds_sha256'] == final_hash, 'Final filled-GDS LVS missing/stale')
    require(lvs['reference_spice_sha256'] == sha(ROOT / 'physical/phy_reference.spice'), 'Stale LVS reference')
    require(lvs['lvs_report_sha256'] == sha(candidate / 'verification/lvs.rpt'), 'LVS report hash mismatch')
    require(lvs['extracted_spice_sha256'] == sha(candidate/'verification'/(TOP+'.spice')), 'Final LVS extraction changed')
    lvs_text=(candidate/'verification/lvs.rpt').read_text()
    require(lvs.get('phy_lvs')==validate_phy_lvs(lvs_text,contract['macro']), 'Final39-device PHY LVS proof differs')
    lvs_bindings = check_final_lvs_bindings(run,candidate,source_pnl,lvs,contract)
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
    from halfduplex_acceptance import validate_all_digital
    digital_tests=validate_all_digital(run,rtl_summary,mapped_summary)
    require(isinstance(digital_tests,dict) and digital_tests.get('passed') is True,
            'Fresh mandatory two-pin RTL/mapped/routed regressions incomplete')
    routed_path=ROOT/'build/rtl'/run.name/'summary.json'
    routed=load(routed_path)
    routed_inputs=bound_hashes(routed['input_sha256'])
    require(routed_inputs.get(str(source_pnl.resolve()))==sha(source_pnl), 'Routed netlist receipt mismatch')
    text=source_pnl.read_text();analog_ports=validate_phy_connections(text)
    analog_lines=[line.strip() for line in text.splitlines() if any('ua['+str(i)+']' in line for i in range(8))]
    require(len(analog_lines)==2 and set(analog_lines)=={'.busp(ua[0]),','.busn(ua[1]),'},
            'Unexpected functional cell/load on a shared or unused analog pad')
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
        'precheck_tests':12, 'digital_tests':digital_tests,'digital_counts':contract['expected_mapping'],
        'design_contract':{'path':relative(Path(contract['_binding']['path'])),'sha256':contract['_binding']['sha256']},
        'notes':['Raw DCF.1a failures retained unchanged; final filled GDS separately passes all official checks and independent full transistor LVS.',
                 'Only additive layer22/4 Dummy COMP fill was allowed; all other mask geometry, labels and tile extent unchanged.',
                 'Analog macro is blackboxed in digital STA and separately qualified in SPICE; no analog timing/noise claim from STA.',
                 'Nominal specify regression is partial simulator-path sanity, not SDF; unsupported ifnone paths are disclosed.',
                 'Shuttle/package/board, full post-fill integration and silicon qualification remain.']}
    local_capacity = check_local_routing_capacity(run,config,contract,current_inputs)
    repair = check_post_grt_repair(run,config,contract,current_inputs)
    hold_policy = check_post_grt_hold_policy(run,config,contract,current_inputs)
    drt_ordering = check_drt_or_k1(run,config,contract,current_inputs,snap)
    clock = check_clock_audit(run, clock_audit, expected, contract)
    analog = check_analog(contract)
    regions = check_regions(run, region_audit, current_inputs, frame, contract)
    row_phase = validate_row_phase(run, config, contract, current_inputs, region_audit, receipt,
                                   resolve_path=actual_path)
    boundary_taps = validate_boundary_taps(run, config, contract, current_inputs, region_audit, receipt,
        resolve_path=actual_path, final_gds=gds, coverage_manifest=candidate/'tap-coverage/manifest.json')
    result.update(frame=frame, die_um=FRAMES[frame]['die_um'][2:], region_audit=regions, original_prelaunch_receipt=relative(receipt),
        original_prelaunch_receipt_sha256=sha(receipt), historical_input_exceptions=input_exceptions,
        clock_audit=clock, halfduplex_analog=analog, post_grt_design_repair=repair, post_grt_hold_policy=hold_policy,
        detailed_route_ordering=drt_ordering,
        local_routing_capacity=local_capacity, row_phase=row_phase, boundary_taps=boundary_taps, continuation_receipts=resume_records,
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
    write_json(out/'halfduplex-analog-summary.json',analog)
    write_json(out/'summary.json',result)
    write_json(out/'manifest.json',{str(p.relative_to(out)):sha(p) for p in out.rglob('*') if p.is_file()})
    print(json.dumps({'passed':True,'written':relative(out),'run':run.name,'final_gds_sha256':final_hash},indent=2))
    return result

if __name__ == '__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('run',type=Path);p.add_argument('candidate',type=Path)
    p.add_argument('--prelaunch',required=True,type=Path)
    p.add_argument('--design-contract',required=True,type=Path)
    p.add_argument('--rtl-summary',required=True,type=Path)
    p.add_argument('--mapped-summary',required=True,type=Path)
    p.add_argument('--resume-receipt',action='append',default=[],type=Path)
    p.add_argument('--clock-audit',required=True,type=Path)
    p.add_argument('--region-audit',required=True,type=Path)
    p.add_argument('--official-fill',type=Path)
    p.add_argument('--supplemental-fill',type=Path)
    p.add_argument('--fill-chain-proof',type=Path)
    p.add_argument('--check-only',action='store_true')
    a=p.parse_args()
    try: audit(a.run.resolve(),a.candidate.resolve(),a.prelaunch.resolve(),[x.resolve() for x in a.resume_receipt],a.clock_audit.resolve(),a.region_audit.resolve(),a.check_only,a.official_fill.resolve() if a.official_fill else None,a.supplemental_fill.resolve() if a.supplemental_fill else None,a.fill_chain_proof.resolve() if a.fill_chain_proof else None,a.design_contract.resolve(),a.rtl_summary.resolve(),a.mapped_summary.resolve())
    except (ValueError,KeyError,OSError,AssertionError,ET.ParseError) as e: sys.exit('Two-pin candidate audit refused: '+str(e))
