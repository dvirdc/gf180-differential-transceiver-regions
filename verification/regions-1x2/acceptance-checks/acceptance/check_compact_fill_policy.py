from pathlib import Path
import copy, hashlib, json, sys
root=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(root/'scripts'))
import audit_regions_candidate as a
base=root/'build/regions_118-comp-closure'; candidate=base/'candidate'
official=root/'build/regions_118-candidate/gds/tt_um_dvirdc_gf180_diff8-comp-fill/summary.json'
supplement=base/'summary.json'; proof=base/'chain-proof.json'
final=candidate/'gds/tt_um_dvirdc_gf180_diff8.gds'
export=a.load(candidate/'export.json')
inputs=[official,supplement,proof,final,root/'scripts/audit_regions_candidate.py',root/'scripts/close_compact_regions_comp.py',root/'scripts/verify_compact_regions_fill_chain.py']
before={str(p.relative_to(root)):a.sha(p) for p in inputs}
def run(frame='1x2'):
 return a.validate_regions_fill(official,export,final,supplement,proof,frame)
accepted=run();assert accepted['supplemental_area_um2']==25 and accepted['final_gds_sha256']==a.sha(final)
original_load=a.load
results=[]
def reject(name,path,mutation,frame='1x2'):
 def changed(p):
  value=original_load(p)
  if Path(p).resolve()==path.resolve():
   value=copy.deepcopy(value);mutation(value)
  return value
 a.load=changed
 try:
  try:run(frame)
  except ValueError as e:results.append({'case':name,'rejected':True,'reason':str(e)})
  else:raise AssertionError('Unexpected acceptance: '+name)
 finally:a.load=original_load
reject('borrow_2x2_policy',supplement,lambda d:None,'2x2')
reject('wrong_frame_hash',supplement,lambda d:d.update(frame_sha256='0'*64))
reject('wrong_marker',supplement,lambda d:d.update(marker='polygon: (0,0;0,5;5,5;5,0)'))
reject('other_legal_lattice_square',supplement,lambda d:d.update(added_squares=[{'lattice_indices':[1,5],'bbox_um':[16.0,41.6,21.0,46.6]}]))
reject('extra_square',supplement,lambda d:d['added_squares'].append(copy.deepcopy(d['added_squares'][0])))
reject('wrong_area',supplement,lambda d:d.update(added_area_um2=50))
reject('dummy_removal',supplement,lambda d:d.update(dummy_comp_removals=True))
reject('unclosed_marker',supplement,lambda d:d.update(local_dcf_derivation_remaining=1))
reject('borrowed_gds_hash',supplement,lambda d:d.update(gds_sha256='0'*64))
reject('changed_deck_hash',supplement,lambda d:d.update(official_drc_deck_sha256='0'*64))
reject('missing_independent_geometry_comparison',proof,lambda d:d.update(supplemental_geometry_equals_declared_squares=False))
reject('wrong_proof_bbox',proof,lambda d:d['combined'].update(bbox_um=[0,0,711.2,325.36]))
def corrupt_layer(d):
 row=next(r for r in d['xor_layers'] if (r['layer'],r['datatype'])!=(22,4));row.update(unchanged=False,xor_area_um2=1)
reject('non_comp_layer_delta',supplement,corrupt_layer)
after={str(p.relative_to(root)):a.sha(p) for p in inputs};assert before==after
out={'passed':True,'scope':'Strict compact fill-policy validation plus in-memory corruption/cross-frame rejection; not standalone physical qualification.','accepted_final_gds_sha256':a.sha(final),'accepted_fill':accepted,'negative_cases':results,'inputs_before':before,'inputs_after':after,'inputs_unchanged':True}
p=root/'build/compact-regions-acceptance/compact-fill-policy-checks.json';assert not p.exists();p.write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps({'passed':True,'negative_cases_rejected':len(results),'final_gds_sha256':a.sha(final),'inputs_unchanged':True},indent=2))
