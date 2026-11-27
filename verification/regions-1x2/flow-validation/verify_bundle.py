from pathlib import Path
import argparse,gzip,hashlib,io,json
p=argparse.ArgumentParser();p.add_argument('--check-sources',action='store_true');args=p.parse_args()
root=Path(__file__).resolve().parent
index=json.loads((root/'provenance-index.json').read_text())
sha=lambda b:hashlib.sha256(b).hexdigest()
expected={e['archived_path'] for e in index['files']}
actual={str(p.relative_to(root)) for p in root.rglob('*') if p.is_file() and p.name!='provenance-index.json'}
assert actual==expected,{'missing':sorted(expected-actual),'extra':sorted(actual-expected)}
gzip_count=0
for e in index['files']:
 data=(root/e['archived_path']).read_bytes()
 assert len(data)==e['archive_bytes'] and sha(data)==e['archive_sha256'],e['archived_path']
 raw=gzip.decompress(data) if e['encoding']=='gzip' else data
 assert len(raw)==e['original_bytes'] and sha(raw)==e['original_sha256'],e['archived_path']
 if e['encoding']=='gzip':
  assert data[4:8]==bytes(4) and not(data[3]&8)
  stream=io.BytesIO()
  with gzip.GzipFile(filename='',mode='wb',fileobj=stream,mtime=0,compresslevel=9) as g:g.write(raw)
  assert stream.getvalue()==data
  gzip_count+=1
 if args.check_sources:
  original=Path(e['original_path']).read_bytes()
  assert len(original)==e['original_bytes'] and sha(original)==e['original_sha256'],e['original_path']
records={e['archived_path']:e for e in index['files']}
report=json.loads((root/'selected-118/independent-semantic-check.json').read_text())
assert report['passed'] and report['original_instances_exact']==3872 and report['original_rows']==150 and report['regions']==7 and len(report['new_diodes'])==4
assert report['input_sha256']==records['selected-118/before.odb.gz']['original_sha256']
assert report['output_sha256']==records['selected-118/after.odb.gz']['original_sha256']
wrapper=(root/'isolated-112/guard-tests/wrapper.tcl').read_bytes()
selected=(root/'selected-118/stage44/1-openroad-diodeinsertion/functional_/antenna_repair.tcl').read_bytes()
assert selected.startswith(wrapper)
guard=json.loads((root/'isolated-112/guard-tests/validation-summary.json').read_text())
assert guard['flow_sha256']==records['source/gf180_regions_flow.py']['original_sha256']
upstream_hash=(root/'selected-118/stage44/1-openroad-diodeinsertion/functional_/UPSTREAM.sha256').read_text().split()[0]
assert upstream_hash==records['source/upstream_antenna_repair.tcl']['original_sha256']
print(json.dumps({'passed':True,'payload_files':len(expected),'gzip_files':gzip_count,'deterministic_gzip_round_trips_verified':True,'original_sources_checked':args.check_sources,'index_sha256':sha((root/'provenance-index.json').read_bytes()),'total_bundle_bytes':sum(p.stat().st_size for p in root.rglob('*') if p.is_file())},indent=2))
