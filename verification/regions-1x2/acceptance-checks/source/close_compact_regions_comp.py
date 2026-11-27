#!/usr/bin/env python3
"""Close one reviewed DCF.1a gap in the exact regions_118 1x2 candidate.

This separate tile-local stage preserves the immutable official COMP fill.
It may add exactly one full 5x5 square on the observed official lattice, inside
one independently reproduced marker and all official material/well keepouts.
The official driver's 26um assumed chip-scribe inset is not treated as the
boundary of a Tiny Tapeout project macro. No PDK/deck/exclusion is modified.
Run with --check-only --guard-tests before independent source review. That
mode performs no filesystem or GDS writes. Normal mode requires a fresh root.
"""
import argparse
import hashlib
import json
import shutil
import xml.etree.ElementTree as ET
from pathlib import Path

import klayout.db as k

TOP = 'tt_um_dvirdc_gf180_diff8'
OFFICIAL_SHA = '81e6c1a2fd4c2aa654d7b5fb3e0c4fa32f6340c1a134b725da5d92f89e08b945'
RAW_SHA = 'd86cb1d0adee258f6c0c698087f04dee88435ba8644ca8fea6b05db141e3d54f'
REPORT_SHA = 'e8aff76f0748b20a1355aa26e83e3003746b2f7ea520a2cf9da50cb7a31b4415'
FRAME_SHA = '482a4daa330ae746487a5b43fd40bec12284885fd3039410308f6aa87e03756e'
PDK_SHA = {
    'scripts/fill_comp.rb': 'd0c6a7842bd594c8dbdf6cace44eb0a7e7d173684811e853358cad2d64da4024',
    'scripts/fill_all.rb': '50c408c946eecbbfbbcf80a5256fb7798784f24b3d74e6f6894dcc9e6888544f',
    'drc/rule_decks/dummy_comp.rb': 'f2f46c908e2c97d7d7491ca602d91b4c29a97e3b60130446998e59acc38a8cc8',
    'drc/gf180mcu.drc': 'e7c7d2597890cfcb4cf0e5312f5652051a119fb3e1cc1772a6e5c04594bc65d8',
}
BBOX_UM = [0, 0, 346.64, 325.36]
MARKER_TEXT = 'polygon: (10,36.095;10,59.2;32,59.2;32,36.095)'
MARKER_DBU = (10000, 36095, 32000, 59200)
# Selected below only after actual lattice/keepout enumeration. One-square
# budget is unconditional; no greedy fallback or clipping is permitted.
SQUARE_DBU = (24000, 43200, 29000, 48200)
LATTICE_INDICES = (2, 5)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def require_hash(path, expected):
    assert path.is_file() and sha(path) == expected, f'Unexpected input bytes: {path}'


def read(path):
    layout = k.Layout()
    layout.read(str(path))
    top = layout.cell(TOP)
    assert top is not None and layout.dbu == 0.001
    assert top.dbbox() == k.DBox(*BBOX_UM), 'Not the pinned 1x2 tile extent'
    return layout, top


def labels(layout, top):
    result = []
    for layer in layout.layer_infos():
        it = top.begin_shapes_rec(layout.layer(layer))
        while not it.at_end():
            shape = it.shape()
            if shape.is_text():
                text = shape.text.transformed(it.trans())
                result.append((layer.layer, layer.datatype, str(text), text.font,
                               text.halign, text.valign, text.size))
            it.next()
    return sorted(result)


def delta(a, at, b, bt):
    assert a.dbu == b.dbu and at.dbbox() == bt.dbbox()
    assert labels(a, at) == labels(b, bt), 'Labels changed'
    all_layers = {(x.layer, x.datatype) for x in a.layer_infos()} | {
        (x.layer, x.datatype) for x in b.layer_infos()}
    checks = []
    addition = k.Region()
    for layer, dtype in sorted(all_layers):
        before = k.Region(at.begin_shapes_rec(a.layer(layer, dtype))).merged()
        after = k.Region(bt.begin_shapes_rec(b.layer(layer, dtype))).merged()
        changed = before ^ after
        if (layer, dtype) == (22, 4):
            assert (before - after).is_empty(), 'Dummy COMP removed'
            addition = after - before
        else:
            assert changed.is_empty(), f'Unexpected geometry change: {layer}/{dtype}'
        checks.append({'layer': layer, 'datatype': dtype,
                       'unchanged': changed.is_empty(),
                       'xor_area_um2': changed.area() * a.dbu * a.dbu})
    return addition, checks


def lattice_indices(box):
    assert box.width() == 5000 and box.height() == 5000, 'Not a full 5x5 square'
    determinant = 8000 * 8000 - 1600 * 1600
    i_num = 8000 * box.left - 1600 * box.bottom
    j_num = 8000 * box.bottom - 1600 * box.left
    assert i_num % determinant == 0 and j_num % determinant == 0, 'Off official lower-left lattice'
    return (i_num // determinant, j_num // determinant)


def context(layout, top):
    def region(layer, datatype=0):
        return k.Region(top.begin_shapes_rec(layout.layer(layer, datatype))).merged()
    comp, dummy, poly = region(22), region(22, 4), region(30)
    nwell, dnwell, lvpwell, dualgate = region(21), region(12), region(204), region(55)
    ndmy, res, pad, ind = region(111, 5), region(110, 5), region(37), region(151, 5)
    ring = lambda r, d: r.sized(d) - r.sized(-d)
    frame = k.Region(top.bbox()).sized(-10000)
    drc_keepout = (ndmy + res + pad + ind + ring(nwell, 1000) +
                   ring(dnwell, 2000) + ring(lvpwell, 1000) + ring(dualgate, 1000))
    def dcf(d):
        return (frame - (comp + d) - drc_keepout).sized(-10000).sized(10000).merged()
    exclusions = {
        'COMP_3.5um': comp.sized(3500), 'dummy_COMP_3um': dummy.sized(3000),
        'Poly2_1.5um': poly.sized(1500), 'Nwell_ring_1.3um': ring(nwell, 1300),
        'DNWELL_ring_4um': ring(dnwell, 4000), 'LVPWELL_ring_1.3um': ring(lvpwell, 1300),
        'Dualgate_ring_1.3um': ring(dualgate, 1300), 'RES_MK_3.5um': res.sized(3500),
        'Pad_7um': pad.sized(7000), 'IND_MK_3um': ind.sized(3000), 'NDMY_3.5um': ndmy.sized(3500),
    }
    marker = k.Region(k.Box(*MARKER_DBU))
    assert (dcf(dummy) ^ marker).is_empty(), 'Independent DCF.1a differs from exact report marker'
    return {'dummy': dummy, 'dcf': dcf, 'exclusions': exclusions, 'frame': frame, 'marker': marker}


def validate_square(boxes, ctx):
    assert len(boxes) == 1, 'Exactly one square is allowed'
    box = boxes[0]
    indices = lattice_indices(box)
    reg = k.Region(box)
    assert (reg - ctx['marker']).is_empty(), 'Square extends outside exact DCF marker'
    assert (reg - ctx['frame']).is_empty(), 'Square extends outside deck extent inset'
    for name, exclusion in ctx['exclusions'].items():
        assert (reg & exclusion).is_empty(), f'Square violates official material/well keepout: {name}'
    assert ctx['dcf'](ctx['dummy'] + reg).is_empty(), 'One square does not close all DCF.1a gaps'
    assert tuple((box.left, box.bottom, box.right, box.top)) == SQUARE_DBU, 'Unreviewed square location'
    assert indices == LATTICE_INDICES
    return reg


def guard_tests(box, ctx, source):
    results = []
    def rejected(name, operation):
        try:
            operation()
        except AssertionError as error:
            results.append({'name': name, 'rejected': True, 'reason': str(error)})
        else:
            raise AssertionError('Guard did not reject: ' + name)
    rejected('changed_source_bytes', lambda: require_hash(source, '0' * 64))
    rejected('zero_square_budget', lambda: validate_square([], ctx))
    rejected('two_square_budget', lambda: validate_square([box, box], ctx))
    rejected('partial_square', lambda: validate_square([k.Box(box.left, box.bottom, box.right-1000, box.top)], ctx))
    rejected('off_lattice_1dbu', lambda: validate_square([k.Box(box.left+1, box.bottom, box.right+1, box.top)], ctx))
    rejected('outside_marker', lambda: validate_square([k.Box(0, 0, 5000, 5000)], ctx))
    blocked = dict(ctx)
    blocked['exclusions'] = dict(ctx['exclusions'], forced_material_keepout=k.Region(box))
    rejected('material_keepout', lambda: validate_square([box], blocked))
    unclosed = dict(ctx)
    unclosed['dcf'] = lambda dummy: ctx['marker']
    rejected('remaining_dcf_gap', lambda: validate_square([box], unclosed))
    return results


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('input_candidate', type=Path)
    parser.add_argument('fresh_output_root', type=Path)
    parser.add_argument('--check-only', action='store_true')
    parser.add_argument('--guard-tests', action='store_true')
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    original, base = args.input_candidate.resolve(), args.fresh_output_root.resolve()
    assert original.is_relative_to(root) and base.is_relative_to(root)
    assert original.is_dir() and not base.exists(), 'Input must exist and output root must be fresh'
    assert SQUARE_DBU is not None and LATTICE_INDICES is not None, 'Unreviewed geometry constants'
    out = base / 'candidate'
    source = original / f'gds/{TOP}.gds'
    raw = original / f'unfilled/{TOP}.gds'
    report_xml = original / 'precheck/drc_gf180mcuD.xml'
    frame = root / 'build/tt-tools/tech/gf180mcuD/def/analog/tt_analog_1x2.def'
    pdk = Path('/pdk/gf180mcuD/libs.tech/klayout/tech')
    official_path = original / f'gds/{TOP}-comp-fill/summary.json'
    precheck_path = original / 'precheck/summary.json'
    for path, expected in [(source, OFFICIAL_SHA), (raw, RAW_SHA),
                           (report_xml, REPORT_SHA), (frame, FRAME_SHA)]:
        require_hash(path, expected)
    for rel, expected in PDK_SHA.items():
        require_hash(pdk / rel, expected)
    precheck = json.loads(precheck_path.read_text())
    official = json.loads(official_path.read_text())
    export = json.loads((original / 'export.json').read_text())
    assert precheck['gds_sha256'] == official['gds_sha256'] == OFFICIAL_SHA
    assert not precheck['passed'] and (precheck['tests'], precheck['errors'], precheck['failures'], precheck['skipped']) == (12, 1, 0, 0)
    assert precheck['report_sha256']['drc_gf180mcuD.xml'] == REPORT_SHA
    assert official['passed'] and official['source_gds_sha256'] == export['gds_sha256'] == RAW_SHA
    assert export['frame'] == '1x2' and export['frame_sha256'] == FRAME_SHA
    assert official['official_comp_algorithm_sha256'] == PDK_SHA['scripts/fill_comp.rb']
    items = ET.parse(report_xml).getroot().findall('./items/item')
    assert len(items) == 1 and items[0].findtext('category').strip("'") == 'DCF.1a'
    assert len(items[0].findall('values/value')) == 1
    assert items[0].findtext('values/value') == MARKER_TEXT
    copied = ['info.yaml', 'src/project.v', f'lef/{TOP}.lef', f'gds/{TOP}.v']
    for rel in copied:
        assert precheck['input_sha256'][rel] == sha(original / rel)
    inputs = [source, raw, report_xml, frame, official_path, precheck_path,
              original / 'export.json', official_path.parent / 'fill_comp_only.rb',
              Path(__file__).resolve(), *[original / rel for rel in copied],
              *[pdk / rel for rel in PDK_SHA]]
    before = {str(p): sha(p) for p in inputs}
    layout, top = read(source)
    raw_layout, raw_top = read(raw)
    official_addition, official_checks = delta(raw_layout, raw_top, layout, top)
    official_area = official_addition.area() * layout.dbu * layout.dbu
    assert official_area == official['dummy_comp_added_area_um2'] > 0
    assert official_addition.count() == official['dummy_comp_added_regions']
    anchors = []
    for polygon in official_addition.each():
        box = polygon.bbox()
        assert (k.Region(polygon) ^ k.Region(box)).is_empty(), 'Official fill is not full squares'
        indices = lattice_indices(box)
        anchors.append({'lattice_indices': list(indices), 'bbox_dbu': [box.left, box.bottom, box.right, box.top]})
    assert len(anchors) >= 2, 'Insufficient observed official lattice anchors'
    ctx = context(layout, top)
    box = k.Box(*SQUARE_DBU)
    expected_addition = validate_square([box], ctx)
    tests = guard_tests(box, ctx, source) if args.guard_tests else []
    after = {str(p): sha(p) for p in inputs}
    assert before == after, 'Inputs changed during preflight'
    plan = {'passed': True, 'check_only': args.check_only,
            'source_gds_sha256': OFFICIAL_SHA, 'raw_gds_sha256': RAW_SHA,
            'frame': '1x2', 'frame_sha256': FRAME_SHA, 'marker': MARKER_TEXT,
            'added_squares': [{'lattice_indices': list(LATTICE_INDICES), 'bbox_um': [v / 1000 for v in SQUARE_DBU]}],
            'official_added_area_um2': official_area, 'observed_official_lattice_anchors': anchors,
            'all_material_well_keepouts_passed': sorted(ctx['exclusions']),
            'guard_tests': tests, 'inputs_unchanged': True, 'input_sha256': before}
    if args.check_only:
        print(json.dumps(plan, indent=2))
        return
    assert layout.cell('COMP_COMPACT_REGIONS_CLOSURE') is None, 'Closure cell already exists'
    cell = layout.create_cell('COMP_COMPACT_REGIONS_CLOSURE')
    cell.shapes(layout.layer(22, 4)).insert(box)
    top.insert(k.CellInstArray(cell.cell_index(), k.Trans()))
    target = out / f'gds/{TOP}.gds'
    target.parent.mkdir(parents=True)
    (base / 'inputs-before.json').write_text(json.dumps(before, indent=2) + '\n')
    layout.write(str(target))
    reread, final_top = read(target)
    original_layout, original_top = read(source)
    observed_addition, checks = delta(original_layout, original_top, reread, final_top)
    assert (observed_addition ^ expected_addition).is_empty(), 'Disk reread differs from exact declared square'
    assert observed_addition.area() == 25000000 and observed_addition.count() == 1
    assert ctx['dcf'](ctx['dummy'] + observed_addition).is_empty()
    for rel in copied:
        destination = out / rel
        destination.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(original / rel, destination)
    for folder in ['unfilled', f'gds/{TOP}-comp-fill']:
        shutil.copytree(original / folder, out / folder)
    (out / 'official').mkdir()
    shutil.copy2(source, out / 'official' / source.name)
    shutil.copy2(original / 'export.json', out / 'export.json')
    after = {str(p): sha(p) for p in inputs}
    assert before == after, 'Inputs changed during closure'
    (base / 'inputs-after.json').write_text(json.dumps(after, indent=2) + '\n')
    summary = dict(plan, check_only=False, scope='Custom additive tile-internal DCF.1a closure after immutable official COMP-only fill; not an official algorithm modification and not standalone signoff.',
                   source=str(source.relative_to(root)), output=str(target.relative_to(root)),
                   gds_sha256=sha(target), generator=str(Path(__file__).resolve().relative_to(root)),
                   generator_sha256=sha(Path(__file__)), added_area_um2=25.0, added_regions=1,
                   official_comp_algorithm_sha256=sha(pdk / 'scripts/fill_comp.rb'),
                   official_drc_dummy_comp_sha256=sha(pdk / 'drc/rule_decks/dummy_comp.rb'),
                   official_drc_deck_sha256=sha(pdk / 'drc/gf180mcu.drc'),
                   dummy_comp_removals=False, all_other_layers_unchanged=True, labels_unchanged=True,
                   bbox_unchanged=True, bbox_um=BBOX_UM, xor_layers=checks,
                   local_dcf_derivation_remaining=0,
                   lattice={'basis_um': [[8, 1.6], [1.6, 8]], 'origin_um': [0, 0], 'anchor': 'square bbox lower-left', 'origin_semantics': 'square bbox lower-left, independently verified against every actual official-stage added square', 'square_um': [5, 5]},
                   rule_interpretation='The pinned 26um chip-scribe assumption is retained in official fill; this narrowly bounded project-macro closure uses the actual DCF marker and all official material/well keepouts. No actual die-scribe rule or deck is altered; whole-shuttle integration remains separate.',
                   limitations=['Fresh unchanged 12 prechecks and full transistor LVS required.', 'No claim of complete post-fill parasitic/noise or whole-shuttle signoff.'])
    (base / 'summary.json').write_text(json.dumps(summary, indent=2) + '\n')
    logs = target.parent / f'{TOP}-comp-closure'
    logs.mkdir()
    (logs / 'summary.json').write_text(json.dumps(summary, indent=2) + '\n')
    shutil.copy2(Path(__file__), logs / Path(__file__).name)
    print(json.dumps({key: summary[key] for key in ['passed', 'source_gds_sha256', 'gds_sha256', 'added_squares', 'added_area_um2']}, indent=2))


if __name__ == '__main__':
    main()
