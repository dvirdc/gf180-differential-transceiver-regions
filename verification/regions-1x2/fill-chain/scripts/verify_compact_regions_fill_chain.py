#!/usr/bin/env python3
"""Independent readback proof of the exact 1x2 official/supplemental COMP chain.

No generator code is imported. Every flattened layer, transformed text label,
removal, extent and observed addition is checked. The official-stage area is
computed from its actual raw/exported geometry; it is not inherited from the
old 2x2 proof. --guard-tests CANDIDATE uses only in-memory negative fixtures.
"""
import argparse
import hashlib
import json
from pathlib import Path

import klayout.db as k

TOP = 'tt_um_dvirdc_gf180_diff8'
BBOX = [0, 0, 346.64, 325.36]
RAW_SHA = 'd86cb1d0adee258f6c0c698087f04dee88435ba8644ca8fea6b05db141e3d54f'
OFFICIAL_SHA = '81e6c1a2fd4c2aa654d7b5fb3e0c4fa32f6340c1a134b725da5d92f89e08b945'
EXPECTED_SQUARES = [{'lattice_indices': [2, 5], 'bbox_um': [24.0, 43.2, 29.0, 48.2]}]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    layout = k.Layout()
    layout.read(str(path))
    top = layout.cell(TOP)
    assert top is not None
    return layout, top


def labels(layout, top):
    values = []
    for layer in layout.layer_infos():
        shapes = top.begin_shapes_rec(layout.layer(layer))
        while not shapes.at_end():
            shape = shapes.shape()
            if shape.is_text():
                text = shape.text.transformed(shapes.trans())
                values.append((layer.layer, layer.datatype, str(text), text.font,
                               text.halign, text.valign, text.size))
            shapes.next()
    return sorted(values)


def compare_layouts(a, at, b, bt):
    assert a.dbu == b.dbu == 0.001, 'DBU changed'
    assert at.dbbox() == bt.dbbox() == k.DBox(*BBOX), 'Pinned 1x2 extent changed'
    assert labels(a, at) == labels(b, bt), 'Transformed labels changed'
    layers = {(layer.layer, layer.datatype) for layer in a.layer_infos()} | {
        (layer.layer, layer.datatype) for layer in b.layer_infos()}
    checks = []
    addition = k.Region()
    for layer, dtype in sorted(layers):
        before = k.Region(at.begin_shapes_rec(a.layer(layer, dtype))).merged()
        after = k.Region(bt.begin_shapes_rec(b.layer(layer, dtype))).merged()
        difference = before ^ after
        if (layer, dtype) == (22, 4):
            assert (before - after).is_empty(), 'Dummy COMP removal'
            addition = after - before
        else:
            assert difference.is_empty(), f'Changed non-dummy-COMP geometry: {layer}/{dtype}'
        checks.append({'layer': layer, 'datatype': dtype,
                       'unchanged': difference.is_empty(),
                       'xor_area_um2': difference.area() * a.dbu * a.dbu})
    return addition, checks


def exact_square(observed, squares):
    assert squares == EXPECTED_SQUARES, 'Unreviewed square declaration'
    expected = k.Region(k.Box(24000, 43200, 29000, 48200))
    assert (observed ^ expected).is_empty(), 'Observed geometry differs from exact declared square'
    assert observed.area() == 25000000 and observed.count() == 1


def guard_tests(candidate):
    source = candidate / f'gds/{TOP}.gds'
    assert sha(source) == OFFICIAL_SHA
    original_hash = sha(source)
    results = []
    def fixture():
        layout = k.Layout()
        layout.dbu = 0.001
        top = layout.create_cell(TOP)
        top.shapes(layout.layer(0, 0)).insert(k.Box(0, 0, 346640, 325360))
        top.shapes(layout.layer(22, 0)).insert(k.Box(10000, 10000, 15000, 15000))
        top.shapes(layout.layer(22, 4)).insert(k.Box(50000, 50000, 55000, 55000))
        top.shapes(layout.layer(34, 10)).insert(k.Text('PIN', k.Trans(40000, 40000)))
        return layout, top
    def rejected(name, operation):
        try:
            operation()
        except AssertionError as error:
            results.append({'name': name, 'rejected': True, 'reason': str(error)})
        else:
            raise AssertionError('Guard failed: ' + name)
    a, at = fixture()
    b, bt = fixture()
    bt.shapes(b.layer(22, 4)).insert(k.Box(24000, 43200, 29000, 48200))
    addition, _ = compare_layouts(a, at, b, bt)
    exact_square(addition, EXPECTED_SQUARES)
    b, bt = fixture()
    bt.shapes(b.layer(34, 0)).insert(k.Box(24000, 43200, 29000, 48200))
    rejected('conductive_layer_addition', lambda: compare_layouts(a, at, b, bt))
    b, bt = fixture()
    bt.shapes(b.layer(22, 4)).clear()
    rejected('dummy_comp_removal', lambda: compare_layouts(a, at, b, bt))
    b, bt = fixture()
    bt.shapes(b.layer(34, 10)).clear()
    bt.shapes(b.layer(34, 10)).insert(k.Text('ALTERED_PIN', k.Trans(40000, 40000)))
    rejected('label_change', lambda: compare_layouts(a, at, b, bt))
    b, bt = fixture()
    bt.shapes(b.layer(0, 0)).insert(k.Box(346640, 0, 346641, 10))
    rejected('extent_change', lambda: compare_layouts(a, at, b, bt))
    wrong = k.Region(k.Box(17600, 49600, 22600, 54600))
    rejected('same_area_wrong_position', lambda: exact_square(wrong, EXPECTED_SQUARES))
    rejected('empty_addition', lambda: exact_square(k.Region(), EXPECTED_SQUARES))
    rejected('forged_declaration', lambda: exact_square(addition, [{'lattice_indices': [1, 6], 'bbox_um': [17.6, 49.6, 22.6, 54.6]}]))
    assert sha(source) == original_hash
    return {'passed': True, 'scope': 'In-memory negative fixtures; no GDS writes',
            'guard_tests': results, 'source_gds_sha256': original_hash}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('closure_root', type=Path, nargs='?')
    parser.add_argument('--guard-tests', type=Path)
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    if args.guard_tests:
        assert args.closure_root is None
        candidate = args.guard_tests.resolve()
        assert candidate.is_relative_to(root)
        print(json.dumps(guard_tests(candidate), indent=2))
        return
    assert args.closure_root is not None
    base = args.closure_root.resolve()
    assert base.is_relative_to(root) and base.is_dir()
    output = base / 'chain-proof.json'
    assert not output.exists(), 'Refusing to overwrite proof'
    generator_report = base / 'summary.json'
    declaration = json.loads(generator_report.read_text())
    official = root / declaration['source']
    final = root / declaration['output']
    raw = official.parent.parent / f'unfilled/{TOP}.gds'
    generator = root / declaration['generator']
    assert generator.resolve() == root / 'scripts/close_compact_regions_comp.py'
    assert final.resolve() == base / f'candidate/gds/{TOP}.gds'
    assert all(path.resolve().is_relative_to(root) for path in [raw, official, final, generator])
    assert sha(raw) == RAW_SHA and sha(official) == OFFICIAL_SHA
    inputs = [raw, official, final, generator, generator_report, Path(__file__).resolve()]
    before = {str(path): sha(path) for path in inputs}
    def compare(source, destination):
        a, at = read(source)
        b, bt = read(destination)
        added, checks = compare_layouts(a, at, b, bt)
        return added, {'source': str(source.relative_to(root)), 'output': str(destination.relative_to(root)),
                       'source_gds_sha256': sha(source), 'gds_sha256': sha(destination),
                       'xor_layers': checks, 'no_dummy_comp_removals': True,
                       'labels_unchanged': True, 'bbox_unchanged': True, 'bbox_um': BBOX,
                       'dummy_comp_added_area_um2': added.area() * a.dbu * a.dbu,
                       'dummy_comp_added_regions': added.count()}
    official_delta, first = compare(raw, official)
    supplemental_delta, second = compare(official, final)
    combined_delta, combined = compare(raw, final)
    exact_square(supplemental_delta, declaration['added_squares'])
    assert (combined_delta ^ (official_delta + supplemental_delta)).is_empty()
    # Compute the actual immutable official stage, not the previous 2x2 area.
    actual_official_area = first['dummy_comp_added_area_um2']
    assert actual_official_area > 0 and actual_official_area == declaration['official_added_area_um2']
    assert second['dummy_comp_added_area_um2'] == declaration['added_area_um2'] == 25
    assert combined['dummy_comp_added_area_um2'] == actual_official_area + 25
    assert second['dummy_comp_added_regions'] == declaration['added_regions'] == 1
    assert combined['dummy_comp_added_regions'] == first['dummy_comp_added_regions'] + 1
    assert declaration['source_gds_sha256'] == sha(official) and declaration['gds_sha256'] == sha(final)
    assert declaration['generator_sha256'] == sha(generator)
    assert declaration['frame'] == '1x2' and declaration['bbox_um'] == BBOX
    after = {str(path): sha(path) for path in inputs}
    assert before == after, 'Proof inputs changed'
    report = {'passed': True,
              'scope': 'Independent two-stage and combined additive22/4 proof, including transformed label text/orientation/font/alignment/size and all flattened layer regions.',
              'raw_export': str(raw.relative_to(root)), 'raw_export_sha256': sha(raw),
              'official': str(official.relative_to(root)), 'official_sha256': sha(official),
              'final': str(final.relative_to(root)), 'final_sha256': sha(final),
              'script': str(Path(__file__).resolve().relative_to(root)), 'script_sha256': sha(Path(__file__)),
              'generator': str(generator.relative_to(root)), 'generator_sha256': sha(generator),
              'generator_report_sha256': sha(generator_report),
              'supplemental_geometry_equals_declared_squares': True,
              'inputs_before': before, 'inputs_after': after, 'inputs_unchanged': True,
              'official_stage': first, 'supplemental_stage': second, 'combined': combined,
              'added_boxes_um': [[24.0, 43.2, 29.0, 48.2]], 'added_lattice_indices': [[2, 5]],
              'lattice_origin_um': [0, 0], 'row_step_um': [8, 1.6], 'column_step_um': [1.6, 8],
              'lattice_anchor': 'box_lower_left',
              'allowed_changes': 'Additions only on22/4 (Dummy COMP), with no removals. All other layer regions, labels and tile extent exactly unchanged.'}
    output.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({'passed': True, 'final_sha256': sha(final),
                      'areas_um2': [actual_official_area, 25, actual_official_area + 25],
                      'all_electrical_geometry_unchanged': True}, indent=2))


if __name__ == '__main__':
    main()
