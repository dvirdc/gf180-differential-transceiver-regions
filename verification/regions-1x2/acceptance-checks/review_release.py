from pathlib import Path
import argparse,gzip,hashlib,json,sys
p=argparse.ArgumentParser();p.add_argument('repository',type=Path);p.add_argument('release',type=Path);p.add_argument('output',type=Path);args=p.parse_args()
root=args.repository.resolve();release=args.release.resolve();output=args.output.resolve()
assert not output.exists()
sys.path.insert(0,str(root/'scripts'))
import package_regions_candidate as pack
sha=lambda b:hashlib.sha256(b).hexdigest()
provenance=json.loads((release/'PROVENANCE.json').read_text())
evidence=release/'verification/regions-1x2'
index=json.loads((evidence/'archive-index.json').read_text())
before={str(p):sha(p.read_bytes()) for p in [release/'PROVENANCE.json',evidence/'archive-index.json',root/'scripts/audit_regions_candidate.py',root/'scripts/package_regions_candidate.py']}
expected=set(provenance['evidence_sha256'])
actual={str(p.relative_to(release)) for p in release.rglob('*') if p.is_file() and p!=release/'PROVENANCE.json'}
assert actual==expected,{'missing':sorted(expected-actual),'extra':sorted(actual-expected)}
total_bytes=(release/'PROVENANCE.json').stat().st_size
for name,digest in provenance['evidence_sha256'].items():
 data=(release/name).read_bytes();assert sha(data)==digest,name;total_bytes+=len(data)
archive_expected=set(index)|{'archive-index.json','summary.json'}
archive_actual={str(p.relative_to(evidence)) for p in evidence.rglob('*') if p.is_file()}
assert archive_actual==archive_expected
compressed=0
for name,entry in index.items():
 data=(evidence/name).read_bytes();raw=gzip.decompress(data) if entry['compressed'] else data
 assert len(raw)==entry['source_bytes'] and sha(raw)==entry['source_sha256'],name
 source=root/entry['source']
 original=source.read_bytes()
 assert len(original)==entry['source_bytes'] and sha(original)==entry['source_sha256'],str(source)
 compressed+=entry['compressed']
run=root/'physical/runs/regions_118';candidate=root/'build/regions_118-comp-closure/candidate'
physical,digital=pack.validate(run,candidate,root/'build/rtl/summary.json',root/'build/regions-evidence/regions_118-mapped/summary.json')
assert provenance['root_artifact_sha256']==physical['candidate_sha256']
assert provenance['implementation_input_sha256']==physical['source_input_sha256']
assert provenance['original_prelaunch_receipt_sha256']==physical['original_prelaunch_receipt_sha256']
assert provenance['historical_input_exceptions']==physical['historical_input_exceptions']==[]
assert physical==json.loads((evidence/'physical-audit/summary.json').read_text())
for name,digest in physical['candidate_sha256'].items():
 assert sha((release/name).read_bytes())==digest==sha((candidate/name).read_bytes()),name
summary=json.loads((evidence/'summary.json').read_text())
assert summary['frame']=='1x2' and summary['die_um']==[346.64,325.36] and summary['gds_sha256']==physical['final_gds_sha256']
assert physical['final_gds_sha256']=='bbf415f3f7f7db7fdf6bee639bf1843229017318ab1a09a1a96f0bf41fc29c2a'
assert before=={name:sha(Path(name).read_bytes()) for name in before}
report={'passed':True,'scope':'Read-only independent release/archive verification plus strict selected-candidate audit replay; no root promotion or CI/shuttle attestation.',
'release':str(release),'release_provenance_sha256':before[str(release/'PROVENANCE.json')],'archive_index_sha256':before[str(evidence/'archive-index.json')],
'evidence_file_count':len(expected),'archive_payload_count':len(index),'gzip_payload_count':compressed,'total_release_bytes':total_bytes,
'complete_release_inventory_and_hashes_verified':True,'all_archive_source_bytes_and_gzip_round_trips_verified':True,'strict_package_validate_replay_matches_selected_audit':True,'selected_candidate_artifacts_identical':True,
'final_gds_sha256':physical['final_gds_sha256'],'original_prelaunch_receipt_sha256':physical['original_prelaunch_receipt_sha256'],'historical_input_exceptions':[],
'checked_script_sha256':{str(Path(name).relative_to(root)):value for name,value in before.items() if name.endswith('.py')},
'inputs_before':before,'inputs_after':before,'inputs_unchanged':True,
'limits':['Package intentionally omits analog wave.dat files while preserving their hashes; full fresh replay needs original toolchain, PDK and workspace inputs.','Root docs, canonical selected configuration, macro/rebuild instructions and source manifest require consistent promotion.','Any supplemental evidence copied into the final release must be added to its final hash manifest.']}
output.write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report,indent=2))
