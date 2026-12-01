#!/usr/bin/env python3
"""Independently extract the exported GF26e GDS and run full transistor LVS.

The extraction and LVS commands retain their existing electrical semantics.
Before/after input receipts bind the exact GDS, extracted circuit, routed
reference, generated Tcl, native SPICE libraries and technology setup.
"""
from pathlib import Path
import subprocess, sys, json, hashlib, re, os, datetime

root = Path(__file__).resolve().parents[1]
if len(sys.argv)!=4:
    raise SystemExit('usage: verify_halfduplex_integrated.py RUN CANDIDATE CONTRACT')
run, candidate, contract_path = (Path(x).resolve() for x in sys.argv[1:4])
sys.path.insert(0,str(root/'tools'))
from design_contract import load_contract
from halfduplex_checks import validate_phy_lvs, validate_phy_connections
contract=load_contract(contract_path)
assert contract['macro']['reference_spice']=='physical/phy_reference.spice'
assert json.loads((candidate/'export.json').read_text())['design_contract_sha256']==hashlib.sha256(contract_path.read_bytes()).hexdigest()
assert run.is_relative_to(root) and candidate.is_relative_to(root)
runner = root / 'tools/run_eda.py'
if not runner.exists(): runner = root.parent / 'toolchain/run_eda.py'
toolchain = Path(os.environ.get('GF_TOOLCHAIN', str(root.parent/'toolchain'))).resolve()
out = candidate / 'verification'
assert not out.exists(), 'Preserve earlier independent extraction/LVS evidence'
out.mkdir(parents=True)
top = 'tt_um_dvirdc_gf180_diff8'
gds = candidate / 'gds' / (top + '.gds')

def local(path):
    return '/work/' + str(path.relative_to(root))

def host(value):
    path = Path(value)
    if value.startswith('/work/'):
        path = root / value[6:]
    elif value.startswith('/pdk/'):
        path = toolchain / 'pdk' / value[5:]
    else:
        raise ValueError('Unexpected LVS input path: ' + value)
    return path.resolve()

def sha(path):
    assert path.is_file(), 'Missing input: ' + str(path)
    return hashlib.sha256(path.read_bytes()).hexdigest()

def hashes(paths):
    return {str(p.resolve()):sha(p.resolve()) for p in sorted(set(paths))}

def write_json(path, value):
    path.write_text(json.dumps(value, indent=2) + '\n')

extract_script = f'''gds maskhints yes
gds read {local(gds)}
load {top}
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
'''
(out / 'extract.tcl').write_text(extract_script)
original_lvs = list(run.glob('*-netgen-lvs/lvs_script.lvs'))
assert len(original_lvs) == 1, 'Expected one selected-run LVS script'
original_lvs = original_lvs[0]
source = original_lvs.read_text()
source = re.sub(r'set circuit1 \[readnet spice [^\]]+\]', f'set circuit1 [readnet spice {local(out)}/{top}.spice]', source)
source = re.sub(r'/nix/\S+/(?:openlane|librelane)/scripts/netgen/setup.tcl', '/pdk/gf180mcuD/libs.tech/netgen/gf180mcuD_setup.tcl', source)
source = re.sub(r'/work/\S+/reports/lvs.netgen.rpt', local(out) + '/lvs.rpt', source).replace(' -blackbox', '')
assert 'phy_reference.spice' in source, 'Missing explicit analog reference'
(out / 'lvs.tcl').write_text(source)
# Read the actual Tcl inputs, including standard cells and optional IO libraries.
readnets = re.findall(r'(?m)^(?:set circuit[12] \[)?readnet (spice|verilog) ([^\s\]]+)', source)
assert readnets, 'No LVS circuit inputs'
readnet_paths = [host(value) for kind,value in readnets if value != '/dev/null']
routed = list(run.glob('*-openroad-fillinsertion/*.pnl.v'))
assert len(routed) == 1
validate_phy_connections(routed[0].read_text())
assert [(kind,value) for kind,value in readnets if kind == 'verilog' and value != '/dev/null'] == [('verilog',local(routed[0]))], 'LVS reference is not this run\'s routed powered netlist'
setup_matches = re.findall(r'(?m)^lvs "\$circuit1 [^"]+" "\$circuit2 [^"]+" (\S+) (\S+) -json$', source)
assert len(setup_matches) == 1 and setup_matches[0][0] == '/pdk/gf180mcuD/libs.tech/netgen/gf180mcuD_setup.tcl' and setup_matches[0][1] == local(out/'lvs.rpt'), 'Unexpected LVS setup/output'
setup = host(setup_matches[0][0])
magicrc = host('/pdk/gf180mcuD/libs.tech/magic/gf180mcuD.magicrc')
magictech = host('/pdk/gf180mcuD/libs.tech/magic/gf180mcuD.tech')
magictcl = host('/pdk/gf180mcuD/libs.tech/magic/gf180mcuD.tcl')
common = [contract_path, root/'scripts/halfduplex_checks.py', root/'tools/design_contract.py', gds, runner, Path(__file__).resolve(), original_lvs, out/'extract.tcl', out/'lvs.tcl', magicrc, magictech, magictcl, setup, toolchain/'librelane-3.1.0.dev3/config.json']
extraction_inputs = [*common, *(p for p in readnet_paths if p != (out/(top+'.spice')).resolve())]
extraction_before = hashes(extraction_inputs)
write_json(out/'extraction-inputs-before.json', extraction_before)
extract_command = [sys.executable, str(runner), 'magic', '-dnull', '-noconsole', '-rcfile', '/pdk/gf180mcuD/libs.tech/magic/gf180mcuD.magicrc', 'extract.tcl']
with (out / 'extract.log').open('w') as log:
    subprocess.run(extract_command, cwd=out, stdout=log, stderr=subprocess.STDOUT, check=True)
extraction_after = hashes(extraction_inputs)
write_json(out/'extraction-inputs-after.json', extraction_after)
assert extraction_before == extraction_after, 'Extraction inputs changed during execution'
lvs_inputs = [*common, *readnet_paths]
lvs_before = hashes(lvs_inputs)
write_json(out/'lvs-inputs-before.json', lvs_before)
lvs_command = [sys.executable, str(runner), 'netgen', '-batch', 'source', local(out/'lvs.tcl')]
with (out / 'netgen.log').open('w') as log:
    subprocess.run(lvs_command, cwd=root, stdout=log, stderr=subprocess.STDOUT, check=True)
lvs_after = hashes(lvs_inputs)
write_json(out/'lvs-inputs-after.json', lvs_after)
assert lvs_before == lvs_after, 'LVS inputs changed during execution'
assert extraction_before == hashes(extraction_inputs), 'Extraction input changed before LVS completion'
report = (out / 'lvs.rpt').read_text()
assert 'Final result: Circuits match uniquely.' in report
assert not re.search(r'cell gf180_diff_phy is a black box', report, re.I)
phy_lvs=validate_phy_lvs(report, contract['macro'])
load_contract(contract_path)
summary = {
    'passed': True, 'design_contract_sha256':sha(contract_path), 'phy_lvs':phy_lvs, 'scope': 'independent final GF26e GDS import and full transistor/resistor LVS, PHY explicitly included',
    'target': 'ttgf26e', 'pdk_revision': '1689ac3f2dc763876eaf967227c7dfe831b031ae',
    'gds_sha256': sha(gds), 'extracted_spice_sha256': sha(out/(top+'.spice')),
    'reference_spice_sha256': sha(root/'physical/phy_reference.spice'), 'lvs_report_sha256': sha(out/'lvs.rpt'),
    'source_lvs_script_sha256':sha(original_lvs), 'routed_netlist_sha256':sha(routed[0]),
    'extract_script_sha256':sha(out/'extract.tcl'), 'lvs_script_sha256':sha(out/'lvs.tcl'),
    'extract_log_sha256':sha(out/'extract.log'), 'netgen_log_sha256':sha(out/'netgen.log'),
    'extraction_inputs_sha256':extraction_before, 'lvs_inputs_sha256':lvs_before,
    'inputs_unchanged_during_extraction_and_lvs':True,
    'commands':{'extract':extract_command,'lvs':lvs_command},
    'completed_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),
}
write_json(out/'summary.json', summary)
print(json.dumps(summary, indent=2))
