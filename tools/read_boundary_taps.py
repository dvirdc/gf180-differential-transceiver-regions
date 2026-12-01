#!/usr/bin/env python3
"""Read the serialized boundary-tap stage ODB without changing it."""
from pathlib import Path
import argparse,json
import odb
import boundary_taps as producer
def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('input_odb',type=Path);p.add_argument('--report',required=True,type=Path);p.add_argument('--persistence-readout',action='store_true');a=p.parse_args()
    a.input_odb=a.input_odb.resolve();a.report=a.report.resolve();before=producer.sha(a.input_odb)
    db=odb.dbDatabase.create();odb.read_db(db,str(a.input_odb));block=db.getChip().getBlock()
    readout=producer.boundary_tap_readout(block);producer.require(readout is not None,'missing enabled readout')
    proof=json.loads((producer.ROOT/readout['proof_path']).read_text())
    contract=producer.load_contract(proof['design_contract']['path'])
    producer.require(contract['_binding']==proof['design_contract'],'readback contract binding changed')
    manifest=proof['source_binding'].get('manifest');manifest_path=producer.ROOT/manifest['path'] if manifest else None
    if manifest:producer.require(producer.sha(manifest_path)==manifest['sha256'],'smoke manifest changed')
    producer.require(producer.bound_sources(contract,manifest_path)==proof['source_binding'],'reader source binding differs')
    snapshot=producer.design_snapshot(block);bound=proof['design_snapshots']['after'];raw=producer.ROOT/bound['path']
    producer.require(producer.sha(raw)==bound['sha256'],'raw after snapshot changed')
    expected=json.loads(raw.read_text())
    if a.persistence_readout:
        for key in ('dbu_per_um','die','core','rows','regions'):
            producer.require(snapshot[key]==expected[key],'persisted fixed geometry differs: '+key)
        producer.require(all(snapshot['block_properties'].get(k)==v for k,v in expected['block_properties'].items()),'persisted original block property changed')
    else:
        producer.require(snapshot==expected,'serialized immediate snapshot differs')
        producer.require(producer.design_metrics(snapshot)==proof['post_insertion_metrics'],'serialized post-insertion metrics differ')
    producer.require(before==producer.sha(a.input_odb),'serialized ODB modified')
    producer.save(a.report,{'schema_version':1,'readout_mode':'persistence' if a.persistence_readout else 'immediate','input_odb':producer.bind(a.input_odb),'helper':producer.bind(producer.__file__),
      'reader':producer.bind(__file__),'boundary_taps':readout,'design_snapshot':snapshot})
    print('FUNCTIONAL_BOUNDARY_TAPS_OUTPUT_READBACK taps='+str(len(readout['taps']))+' unchanged=true')
if __name__=='__main__':main()
