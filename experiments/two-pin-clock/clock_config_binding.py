"""Bind a native final STA replay to its unchanged full run configuration."""
from pathlib import Path
import re
import sys
from clock_common import ROOT, CORNERS, require, sha, load
sys.path.insert(0, str(ROOT/'tools'))
from design_contract import validate_config_rtl

REQUIRED_NATIVE = frozenset((
    'DESIGN_DIR', 'DESIGN_NAME', 'PDK', 'PDK_ROOT', 'STD_CELL_LIBRARY',
    'DEFAULT_CORNER', 'STA_CORNERS', 'CLOCK_PORT', 'CLOCK_NET', 'CLOCK_PERIOD',
    'CELL_LIBS', 'PAD_LIBS', 'EXTRA_LIBS', 'SIGNOFF_SDC_FILE',
))


def validate_config_pair(native, resolved, contract, path_resolver=None):
    """Check real serialized values; never augment or rewrite the native config."""
    resolve = lambda value: Path(path_resolver(value) if path_resolver else value).resolve()
    require(isinstance(native, dict) and isinstance(resolved, dict), 'Require native and resolved config objects')
    require(REQUIRED_NATIVE <= native.keys(), 'Native final STA config lacks required identity/timing/library fields')
    require({'DESIGN_CONTRACT', 'VERILOG_FILES', 'PNR_SDC_FILE', 'SIGNOFF_SDC_FILE'} <= resolved.keys(),
            'Full run config lacks contract, RTL or source constraints')
    for key, value in native.items():
        if key != 'meta':
            require(key in resolved and value == resolved[key], 'Native STA/full-run config differs: '+key)
    require(native.get('meta', {}).get('step') == 'OpenROAD.STAPostPNR', 'Wrong native STA step identity')
    require(native.get('meta', {}).get('librelane_version') == resolved.get('meta', {}).get('librelane_version')
            == '3.1.0.dev3', 'Native/full-run pinned LibreLane version differs')
    require(native['DESIGN_NAME'] == contract['top'], 'Wrong contracted top')
    require(resolve(native['DESIGN_DIR']) == resolve(contract['_binding']['path']).parent,
            'Native/full-run design directory differs from contract')
    require(native['PDK'] == 'gf180mcuD' and native['STD_CELL_LIBRARY'] == 'gf180mcu_fd_sc_mcu7t5v0',
            'Wrong GF180 technology or standard-cell library')
    require(native['CLOCK_PORT'] == 'clk' and native['CLOCK_NET'] is None
            and type(native['CLOCK_PERIOD']) in (int, float) and native['CLOCK_PERIOD'] == 625,
            'Wrong clock port, net or 625ns period')
    require(isinstance(native['STA_CORNERS'], list) and len(native['STA_CORNERS']) == 9
            and set(native['STA_CORNERS']) == CORNERS
            and native['DEFAULT_CORNER'] == 'nom_tt_025C_3v30', 'Wrong nine-corner/default-corner selection')
    require(isinstance(native['CELL_LIBS'], dict) and bool(native['CELL_LIBS']), 'Missing native cell libraries')
    require(resolve(resolved['DESIGN_CONTRACT']) == resolve(contract['_binding']['path'])
            and sha(resolve(resolved['DESIGN_CONTRACT'])) == contract['_binding']['sha256'],
            'Full run uses a different source-bound design contract')
    require(isinstance(resolved['VERILOG_FILES'], list), 'Full run RTL must be a file list')
    validate_config_rtl(contract, [resolve(p) for p in resolved['VERILOG_FILES']])
    for relative, digest in contract['rtl_inputs_sha256'].items():
        require(sha(ROOT/relative) == digest, 'Source-bound RTL changed: '+relative)
    source_sdcs = []
    for key in ('PNR_SDC_FILE', 'SIGNOFF_SDC_FILE'):
        value = resolved[key]
        require(isinstance(value, str) and Path(value).is_absolute(), 'Missing absolute source SDC: '+key)
        path = resolve(value)
        require(path.is_file() and path.is_relative_to(ROOT), 'Source SDC is not repository-local: '+key)
        digest = sha(path)
        require(contract['other_inputs_sha256'].get(str(path.relative_to(ROOT))) == digest,
                'Source SDC is not bound by the reviewed contract: '+key)
        source_sdcs.append(digest)
    require(source_sdcs[0] == source_sdcs[1], 'PNR/signoff constraints differ')
    # STAPostPNR prepare_env uses the native SIGNOFF_SDC_FILE. The generated
    # state SDC is separately bound, and is not substituted for this source SDC.


def validate_run_binding(stage, contract, path_resolver=None):
    """Read the sibling resolved.json and original completed STA views, fail closed."""
    recorded_stage = Path(stage)
    resolve = lambda value: Path(path_resolver(value) if path_resolver else value).resolve()
    actual_stage = resolve(stage)
    require(recorded_stage.is_absolute() and re.fullmatch(r'\d+-openroad-stapostpnr', recorded_stage.name),
            'Require one exact final STAPostPNR stage')
    run_dir = actual_stage.parent
    run_path = recorded_stage.parent/'resolved.json'
    require(resolve(run_path).parent == run_dir and resolve(run_path).name == 'resolved.json',
            'Resolved config belongs to a different native run')
    require(resolve(run_path).is_file(), 'Same-run resolved.json is missing')
    for name in ('config.json', 'state_in.json', 'state_out.json'):
        require((actual_stage/name).is_file(), 'Completed native STA file missing: '+name)
    native = load(actual_stage/'config.json')
    resolved = load(resolve(run_path))
    validate_config_pair(native, resolved, contract, path_resolver)
    state = load(actual_stage/'state_in.json')
    completed = load(actual_stage/'state_out.json')
    require(isinstance(state, dict) and isinstance(completed, dict), 'Require native STA state objects')
    require(isinstance(state.get('spef'), dict) and set(state['spef']) == {'min_*', 'nom_*', 'max_*'},
            'Require three real extracted SPEF views')
    for key in ('nl', 'odb', 'sdc', 'spef'):
        require(key in state and completed.get(key) == state[key], 'Completed native STA changed replay view: '+key)
    views = [state['nl'], state['odb'], state['sdc'], *state['spef'].values()]
    require(len(set(state['spef'].values())) == 3, 'Extracted RC corners reuse the same SPEF')
    for value in views:
        require(isinstance(value, str) and Path(value).is_absolute(), 'Require absolute native view paths')
        path = resolve(value)
        require(path.is_file() and path.is_relative_to(run_dir), 'Native STA view missing or belongs to another run: '+value)
    return {'path': str(run_path), 'sha256': sha(resolve(run_path))}


def validate_recorded_run_binding(stage, contract, recorded, input_hashes, path_resolver=None):
    """Replay the producer binding before a stored audit may be summarized."""
    require(isinstance(recorded, dict), 'Missing same-run resolved configuration binding')
    actual = validate_run_binding(stage, contract, path_resolver)
    require(recorded == actual, 'Same-run resolved configuration binding differs')
    require(input_hashes.get(actual['path']) == actual['sha256'],
            'Same-run resolved configuration absent from input hashes')
    return actual
