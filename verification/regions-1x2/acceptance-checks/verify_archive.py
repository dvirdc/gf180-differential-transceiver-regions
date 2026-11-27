from pathlib import Path
import argparse,hashlib,json
p=argparse.ArgumentParser();p.add_argument('--check-sources',action='store_true');args=p.parse_args()
root=Path(__file__).resolve().parent
sha=lambda b:hashlib.sha256(b).hexdigest()
index=json.loads((root/'provenance-index.json').read_text())
expected={e['archived_path'] for e in index['files']}
actual={str(p.relative_to(root)) for p in root.rglob('*') if p.is_file() and p!=root/'provenance-index.json'}
assert actual==expected,{'missing':sorted(expected-actual),'extra':sorted(actual-expected)}
for e in index['files']:
 raw=(root/e['archived_path']).read_bytes()
 assert len(raw)==e['archive_bytes'] and sha(raw)==e['archive_sha256'],e['archived_path']
 assert e['archive_sha256']==e['original_sha256'] and e['archive_bytes']==e['original_bytes']
 if args.check_sources:
  source=Path(e['original_path']).read_bytes()
  assert len(source)==e['original_bytes'] and sha(source)==e['original_sha256'],e['original_path']
load=lambda p:json.loads((root/p).read_text())
reg=load('acceptance/fill-extension-regression-v2.json')
assert reg['both_pinned_frames_accepted'] and len(reg['negative_frame_cases'])==5
assert reg['existing_2x2_full_audit_and_package_validation']=='passed with exact unchanged physical summary'
for name,digest in reg['source_sha256'].items():
 assert sha((root/'source'/Path(name).name).read_bytes())==digest
policy=load('acceptance/compact-fill-policy-checks.json')
assert policy['passed'] and policy['inputs_unchanged'] and policy['inputs_before']==policy['inputs_after']
assert len(policy['negative_cases'])==13 and all(x['rejected'] for x in policy['negative_cases'])
for name,digest in policy['inputs_before'].items():
 if name.startswith('scripts/'):assert sha((root/'source'/Path(name).name).read_bytes())==digest
preflight=load('preflight/summary.json')
assert preflight['passed'] and preflight['generator_guard_count']==8 and preflight['independent_verifier_guard_count']==7 and preflight['observed_official_lattice_anchors']==33
for name,digest in preflight['input_sha256'].items():
 path=root/('source' if name.startswith('scripts/') else 'preflight')/Path(name).name
 assert sha(path.read_bytes())==digest,name
generator=load('preflight/generator-check.stdout');verifier=load('preflight/independent-check.stdout')
assert generator['passed'] and generator['check_only'] and generator['inputs_unchanged'] and len(generator['observed_official_lattice_anchors'])==33
assert len(generator['guard_tests'])==8 and all(x['rejected'] for x in generator['guard_tests'])
assert verifier['passed'] and len(verifier['guard_tests'])==7 and all(x['rejected'] for x in verifier['guard_tests'])
review=load('release-review.json')
assert review['passed'] and review['selected_candidate_artifacts_identical'] and review['strict_package_validate_replay_matches_selected_audit']
assert review['evidence_file_count']==1955 and review['archive_payload_count']==1948 and review['gzip_payload_count']==63
assert review['final_gds_sha256']==policy['accepted_final_gds_sha256']=='bbf415f3f7f7db7fdf6bee639bf1843229017318ab1a09a1a96f0bf41fc29c2a'
for name,digest in review['checked_script_sha256'].items():
 assert sha((root/'source'/Path(name).name).read_bytes())==digest
print(json.dumps({'passed':True,'payload_files':len(expected),'original_sources_checked':args.check_sources,'frame_negative_cases':5,'fill_policy_negative_cases':13,'preflight_negative_cases':15,'selected_final_gds_sha256':review['final_gds_sha256'],'index_sha256':sha((root/'provenance-index.json').read_bytes()),'total_archive_bytes':sum(p.stat().st_size for p in root.rglob('*') if p.is_file())},indent=2))
