#!/usr/bin/env python3
"""Render an exact region-layout GDS, with separate optional annotation views.

Usage (host):
  python3 tools/render_regions.py build/CANDIDATE/gds/tt_um_dvirdc_gf180_diff8.gds \
      --regions physical/regions_floorplan_NN.json \
      --regions-audit build/CANDIDATE/region-audit.json

The host needs rsvg-convert. GDS parsing uses the pinned precheck Python runtime
via tools/run_librelane.py when gdstk is not installed on the host. SVG layer
colors use the same native gdstk palette as the earlier compact-layout preview.
All polygons and paths are retained; GDS text labels are omitted in memory only.
The raw view has no explanatory overlay. Annotation views are separate files.
No GDS or region-audit file is modified. Rendering does not establish signoff.
"""
from pathlib import Path
import argparse
import hashlib
import importlib.util
import json
import re
import shutil
import struct
import subprocess
import sys
from html import escape

ROOT = Path(__file__).resolve().parents[1]
SCALE = 10
LABELS = {
    'spi': 'SPI / configuration / timing',
    'tx': 'Pattern generator / UART TX',
    'rx': 'UART RX / receive register',
    'bist': 'BIST controller / comparison',
    'counters': 'Live 32-bit counters',
    'snapshot': 'Snapshots / SPI readback',
    'infrastructure': 'Clock / reset support',
    'phy': 'Differential analog PHY',
}
FRAMES = {'1x2': (346.64, 325.36), '2x2': (711.2, 325.36)}
REGION_NAMES = set(LABELS) - {'phy'}
SHORT_LABELS = {'infrastructure': 'Clock / reset'}
COLORS = ['#7dd3fc', '#fda4af', '#c4b5fd', '#fde68a', '#6ee7b7', '#fdba74', '#cbd5e1', '#f0abfc']


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def arguments():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('gds', type=Path)
    p.add_argument('--regions-audit', type=Path)
    p.add_argument('--regions', type=Path, default=Path('physical/regions_floorplan_03.json'),
                   help='Exact region specification corresponding to the realized audit (default: original 2x2 map); a specification alone never adds an overlay')
    p.add_argument('--output-prefix', type=Path, default=Path('build/previews/gf180-regions-2x2'))
    p.add_argument('--top', default='tt_um_dvirdc_gf180_diff8')
    p.add_argument('--width', type=int, default=2800)
    p.add_argument('--screen-width', type=int, default=1600)
    p.add_argument('--baseline-test', action='store_true', help='Mark a raw-only 1x2 baseline preview; output prefix must contain baseline')
    p.add_argument('--overwrite', action='store_true')
    p.add_argument('--svg-stage', action='store_true', help=argparse.SUPPRESS)
    a = p.parse_args()
    a.gds = a.gds.resolve()
    a.output_prefix = a.output_prefix.resolve()
    a.regions = a.regions.resolve()
    if a.regions_audit:
        a.regions_audit = a.regions_audit.resolve()
    for path in [a.gds, a.output_prefix, a.regions, *([a.regions_audit] if a.regions_audit else [])]:
        if not path.is_relative_to(ROOT):
            p.error('All input/output paths must be inside this repository for the pinned runtime mount')
    if a.baseline_test and 'baseline' not in a.output_prefix.name:
        p.error('Baseline test output prefix must contain baseline')
    if a.baseline_test and a.regions_audit:
        p.error('Baseline previews must remain raw and unannotated')
    if a.width < 200 or a.screen_width < 200:
        p.error('Image widths must be at least 200 pixels')
    return a


def output(a, suffix):
    return Path(str(a.output_prefix) + suffix)


def canonical_ids(svg):
    # gdstk polygon IDs include process-local pointers, which are not geometry.
    # Replace them deterministically without changing any coordinates or styles.
    ids = {}
    def replace(match):
        key = match.group(0)
        if key not in ids:
            ids[key] = 'geometry_%07d' % len(ids)
        return ids[key]
    return re.sub(r'0x[0-9a-fA-F]+', replace, svg)


def frame_from_bbox(bbox):
    flat = [*bbox[0], *bbox[1]]
    matches = [name for name, (width, height) in FRAMES.items()
               if all(abs(v-e) <= 0.001 for v, e in zip(flat, [0, 0, width, height]))]
    assert len(matches) == 1, ('Unsupported layout frame', bbox, FRAMES)
    return matches[0]


def validate_region_boxes(boxes, metadata):
    x0, y0 = metadata['bounding_box_um'][0]
    x1, y1 = metadata['bounding_box_um'][1]
    for name, box in boxes:
        bx0, by0, bx1, by1 = box
        assert x0 <= bx0 < bx1 <= x1 and y0 <= by0 < by1 <= y1, ('Region outside actual GDS frame', name, box)
    for i, (name, a) in enumerate(boxes):
        for other, b in boxes[i+1:]:
            assert not (a[0] < b[2] and b[0] < a[2] and a[1] < b[3] and b[1] < a[3]), ('Overlapping annotation regions', name, other)


def generate_svg(a):
    import gdstk
    source_hash = sha(a.gds)
    lib = gdstk.read_gds(a.gds)
    tops = lib.top_level()
    assert len(tops) == 1 and tops[0].name == a.top, 'Unexpected top-level cells'
    top = tops[0]
    bbox = [[float(v) for v in row] for row in top.bounding_box()]
    frame = frame_from_bbox(bbox)
    assert not a.baseline_test or frame == '1x2', 'Baseline test expects the 1x2 frame'
    width_um, height_um = FRAMES[frame]
    phy_refs = [ref for ref in top.references if ref.cell_name == 'gf180_diff_phy']
    assert len(phy_refs) == 1, 'Expected exactly one actual compact PHY reference'
    phy_bbox = [[float(v) for v in row] for row in phy_refs[0].bounding_box()]
    omitted_labels = sum(len(c.labels) for c in lib.cells)
    for cell in lib.cells:
        cell.remove(*list(cell.labels))
    target = output(a, '.svg')
    assert a.overwrite or not target.exists(), 'Refusing to overwrite existing render'
    target.parent.mkdir(parents=True, exist_ok=True)
    top.write_svg(target, scaling=SCALE, pad='1%', background='#111827')
    target.write_text(canonical_ids(target.read_text()))
    assert sha(a.gds) == source_hash, 'Source GDS changed during rendering'
    metadata = {
        'source': str(a.gds.relative_to(ROOT)), 'source_sha256': source_hash,
        'source_bytes': a.gds.stat().st_size, 'top_cell': top.name,
        'frame': frame, 'dimensions_um': [width_um, height_um],
        'bounding_box_um': bbox, 'phy_bbox_um': [*phy_bbox[0], *phy_bbox[1]], 'gdstk_version': gdstk.__version__,
        'cell_definitions': len(lib.cells), 'labels_omitted_in_memory': omitted_labels,
        'baseline_test': a.baseline_test, 'source_unchanged': True,
        'scope': 'Direct render of source GDS polygon/path geometry. GDS text labels omitted in memory only. Layer colors are the native gdstk palette; separate annotation overlays do not change geometry or raw colors. Rendering is not signoff evidence.',
        'svg': {'path': str(target.relative_to(ROOT)), 'sha256': sha(target)},
    }
    output(a, '-render.json').write_text(json.dumps(metadata, indent=2) + '\n')


def regions_from_audit(path, spec_path):
    report = json.loads(path.read_text())
    # Only realized/audited boxes may annotate a physical candidate. The planned
    # physical/regions_floorplan_NN.json is deliberately not accepted here.
    assert report.get('passed') is True, 'Annotations require a passing realized placement audit'
    regions = report['regions']
    if isinstance(regions, list):
        regions = {r['name']: r for r in regions}
    assert set(regions) == REGION_NAMES, ('Unexpected functional regions', sorted(regions))
    spec = json.loads(spec_path.read_text())['regions']
    assert set(spec) == REGION_NAMES, ('Unexpected region specification', sorted(spec))
    declared_spec_hash = report.get('region_spec', {}).get('sha256')
    if declared_spec_hash:
        assert declared_spec_hash == sha(spec_path), 'Region audit binds a different specification'
    boxes = []
    for name, region in regions.items():
        bbox = region.get('bbox_um') or region.get('actual_bbox_um')
        assert bbox and len(bbox) == 4, ('Missing realized region bbox', name)
        box = list(map(float, bbox))
        planned = list(map(float, spec[name]['bbox_um']))
        assert len(planned) == 4 and all(abs(x-y) <= 1e-6 for x, y in zip(box, planned)), ('Realized region differs from selected specification', name)
        boxes.append((name, box))
    macros = report.get('analog_macros', report.get('macros', []))
    if isinstance(macros, dict):
        macros = [dict(row, name=name) for name, row in macros.items()]
    for macro in macros:
        if macro.get('name') == 'phy' or macro.get('instance') == 'phy':
            boxes.append(('phy', list(map(float, macro['bbox_um']))))
    # The compact analog macro is fixed by this candidate family. When the audit
    # does not inventory it explicitly, discover its bbox from the actual GDS
    # reference in the pinned GDS stage instead of guessing its location.
    return report, boxes


def annotated_svg(a, metadata):
    report, boxes = regions_from_audit(a.regions_audit, a.regions)
    assert not a.baseline_test
    if not any(name == 'phy' for name, _ in boxes):
        boxes.append(('phy', metadata['phy_bbox_um']))
    validate_region_boxes(boxes, metadata)
    audited_phy = next(box for name, box in boxes if name == 'phy')
    assert all(abs(x-y) <= 0.001 for x, y in zip(audited_phy, metadata['phy_bbox_um'])), 'Audited PHY bounds differ from actual GDS reference'
    # If the report binds a GDS, it must be the rendered GDS. Some region audits
    # bind the final routed ODB, with GDS binding performed by the package audit.
    report_gds_hash = report.get('gds_sha256') or report.get('source_gds_sha256')
    if report_gds_hash:
        assert report_gds_hash == metadata['source_sha256'], 'Region report refers to another GDS'
    text = output(a, '.svg').read_text()
    view = re.search(r'viewBox="([^"]+)"', text)
    x, y, w, h = map(float, view.group(1).split())
    header = 150.0
    footer = 145.0
    text = text[:view.start(1)] + f'{x:g} {y-header:g} {w:g} {h+header+footer:g}' + text[view.end(1):]
    text = re.sub(r'height="[^"]+"', f'height="{h+header+footer:g}"', text, count=1)
    elements = [f'<g id="explanatory-overlay" font-family="Helvetica, Arial, sans-serif">',
        f'<rect x="{x:g}" y="{y-header:g}" width="{w:g}" height="{header:g}" fill="#111827"/>',
        f'<text x="{x+35:g}" y="{y-55:g}" fill="#f8fafc" font-size="70" font-weight="700">GF180 transceiver - functional placement regions</text>']
    for index, (name, box) in enumerate(boxes):
        bx0, by0, bx1, by1 = box
        sx, sy, sw, sh = SCALE*bx0, -SCALE*by1, SCALE*(bx1-bx0), SCALE*(by1-by0)
        color = COLORS[index % len(COLORS)]
        label = LABELS.get(name, name.replace('_', ' ').title())
        if sw < 700:
            label = SHORT_LABELS.get(name, label)
        font_size = min(57.0, max(14.0, (sw-65)/(max(1,len(label))*0.55)))
        pill_width = min(sw-24, len(label)*font_size*0.55+45)
        elements += [
            f'<rect x="{sx:g}" y="{sy:g}" width="{sw:g}" height="{sh:g}" fill="none" stroke="{color}" stroke-width="8" stroke-dasharray="24 12"/>',
            f'<rect x="{sx+12:g}" y="{sy+12:g}" width="{pill_width:g}" height="84" rx="12" fill="#111827" fill-opacity="0.94" stroke="{color}" stroke-width="3"/>',
            f'<text x="{sx+32:g}" y="{sy+70:g}" fill="#f8fafc" font-size="{font_size:g}" font-weight="700">{escape(label)}</text>',
        ]
    elements += [f'<rect x="{x:g}" y="{y+h:g}" width="{w:g}" height="{footer:g}" fill="#111827"/>',
        f'<text x="{x+35:g}" y="{y+h+65:g}" fill="#cbd5e1" font-size="48">{metadata["dimensions_um"][0]:g} x {metadata["dimensions_um"][1]:g} um | Colors show fabrication layers; dashed boxes and labels are explanatory overlays.</text>',
        f'<text x="{x+35:g}" y="{y+h+120:g}" fill="#94a3b8" font-size="40">Source GDS SHA-256: {metadata["source_sha256"]}</text>', '</g>']
    text = text.rsplit('</svg>', 1)[0] + '\n' + '\n'.join(elements) + '\n</svg>\n'
    target = output(a, '-annotated.svg')
    target.write_text(text)
    metadata['annotation'] = {'regions_path': str(a.regions.relative_to(ROOT)), 'regions_sha256': sha(a.regions),
        'audit_path': str(a.regions_audit.relative_to(ROOT)), 'audit_sha256': sha(a.regions_audit),
        'regions': {name: box for name, box in boxes}, 'svg_path': str(target.relative_to(ROOT)), 'svg_sha256': sha(target),
        'scope': 'Dashed region outlines and labels overlay the direct GDS view; no physical geometry is added or changed. See raw PNG for an unobstructed rendering.'}
    return target


def png_dimensions(path):
    with path.open('rb') as f:
        header = f.read(24)
    assert header[:8] == b'\x89PNG\r\n\x1a\n'
    return list(struct.unpack('>II', header[16:24]))


def main():
    a = arguments()
    if a.svg_stage:
        generate_svg(a)
        return
    converter = shutil.which('rsvg-convert')
    assert converter, 'Install/use rsvg-convert on the host for PNG rasterization'
    if importlib.util.find_spec('gdstk'):
        generate_svg(a)
    else:
        argv = ['python3', str(ROOT/'tools/run_librelane.py'), '--precheck-python', '/work/tools/render_regions.py',
            '/work/'+str(a.gds.relative_to(ROOT)), '--output-prefix', '/work/'+str(a.output_prefix.relative_to(ROOT)),
            '--top', a.top, '--svg-stage']
        if a.baseline_test: argv.append('--baseline-test')
        if a.overwrite: argv.append('--overwrite')
        subprocess.run(argv, cwd=ROOT, check=True)
    metadata_path = output(a, '-render.json')
    metadata = json.loads(metadata_path.read_text())
    metadata['rsvg_version'] = subprocess.check_output([converter, '--version'], text=True).strip()
    renders = [('raw', output(a, '.svg'), output(a, '.png'), a.width),
               ('screen', output(a, '.svg'), output(a, '-screen.png'), a.screen_width)]
    if a.regions_audit:
        annotated = annotated_svg(a, metadata)
        renders += [('annotated', annotated, output(a, '-annotated.png'), a.width),
                    ('annotated_screen', annotated, output(a, '-annotated-screen.png'), a.screen_width)]
    metadata['pngs'] = {}
    for label, svg, png, width in renders:
        assert a.overwrite or not png.exists(), 'Refusing to overwrite existing PNG'
        subprocess.run([converter, '-w', str(width), '-o', str(png), str(svg)], check=True)
        metadata['pngs'][label] = {'path': str(png.relative_to(ROOT)), 'sha256': sha(png), 'pixels': png_dimensions(png)}
    assert sha(a.gds) == metadata['source_sha256'], 'Source GDS changed during rendering'
    if a.regions_audit:
        assert sha(a.regions) == metadata['annotation']['regions_sha256'], 'Region specification changed during rendering'
        assert sha(a.regions_audit) == metadata['annotation']['audit_sha256'], 'Region audit changed during rendering'
    metadata['renderer_sha256'] = sha(Path(__file__))
    metadata_path.write_text(json.dumps(metadata, indent=2) + '\n')
    print(json.dumps({'source_sha256': metadata['source_sha256'], 'baseline_test': metadata['baseline_test'],
        'outputs': metadata['pngs'], 'metadata': str(metadata_path.relative_to(ROOT))}, indent=2))


if __name__ == '__main__':
    main()
