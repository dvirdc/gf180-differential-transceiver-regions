#!/usr/bin/env python3
"""Archive a fully checked two-pin physically partitioned 1x2 candidate into a NEW build directory only.

This is a local artifact/evidence bundle, not promotion of root release files,
remote CI attestation, or shuttle submission. All original reports and hashes
are retained. The verified 1x2 release and its verification tree are untouched.
"""
from pathlib import Path
import argparse, gzip, hashlib, json, shutil, sys, tempfile
from audit_halfduplex_candidate import (ROOT, TOP, REVISION, require, load, sha,
    one, relative, check_hashes, bound_hashes, actual_path, write_json, audit, FRAMES)


def validate(run, candidate, rtl_path, actual_mapped_path):
    evidence = candidate/'physical-audit'
    check_hashes(load(evidence/'manifest.json'), evidence)
    physical = load(evidence/'summary.json')
    require(physical.get('passed') is True and physical.get('frame') in FRAMES, 'Region candidate physical audit has not passed')
    require(physical['run'] == run.name, 'Region candidate audit describes another run')
    check_hashes(physical['candidate_sha256'], candidate)
    check_hashes(physical['source_input_sha256'], ROOT)
    replay = audit(run,candidate,ROOT/physical['original_prelaunch_receipt'],
        [ROOT/x['receipt'] for x in physical['continuation_receipts']],
        (ROOT/physical['clock_audit']['summary']).parent, ROOT/physical['region_audit']['report'], check_only=True,
        official_fill=ROOT/physical['fill_chain']['official_report'],
        supplemental_fill=ROOT/physical['fill_chain']['supplemental_report'] if physical['fill_chain']['supplemental_report'] else None,
        fill_chain_proof=ROOT/physical['fill_chain']['chain_proof'] if physical['fill_chain']['chain_proof'] else None,
        design_contract=ROOT/physical['design_contract']['path'], rtl_summary=rtl_path, mapped_summary=actual_mapped_path)
    require(replay == physical, 'Region candidate evidence changed since its physical audit')
    # Every current behavioral, mapped and routed suite must be named in the
    # new acceptance inventory; historical 44-case evidence cannot qualify it.
    from halfduplex_acceptance import validate_all_digital
    digital = validate_all_digital(run, rtl_path, actual_mapped_path)
    require(digital == physical['digital_tests'], 'Digital evidence changed since physical audit')
    return physical, {'rtl':rtl_path,'actual-synthesis':actual_mapped_path}


def package(run,candidate,output,physical,digital):
    require(output.is_relative_to(ROOT/'build') and not output.exists(), 'Output must be a NEW directory under build')
    require(not output.is_relative_to(candidate) and not candidate.is_relative_to(output), 'Output and candidate must be separate directories')
    root_before={relative(p):sha(p) for p in [ROOT/'PROVENANCE.json',ROOT/'info.yaml',ROOT/'gds'/(TOP+'.gds'),ROOT/'gds'/(TOP+'.v'),ROOT/'lef'/(TOP+'.lef')]}
    with tempfile.TemporaryDirectory(prefix='halfduplex-package-',dir=ROOT/'build') as tmp:
        stage=Path(tmp); evidence=stage/('verification/two-pin-'+physical['frame']); evidence.mkdir(parents=True)
        index={}
        def copy(p,rel,compress=False):
            p=p.resolve();dest=evidence/rel;dest.parent.mkdir(parents=True,exist_ok=True)
            raw=p.read_bytes();h=sha(p)
            require(hashlib.sha256(raw).hexdigest()==h,'Archive source changed while reading: '+str(p))
            if compress:
                dest=dest.with_name(dest.name+'.gz');dest.write_bytes(gzip.compress(raw,mtime=0))
                require(gzip.decompress(dest.read_bytes())==raw,'Compressed archive mismatch')
            else: shutil.copyfile(p,dest)
            index[str(dest.relative_to(evidence))]={'source':relative(p),'source_sha256':h,'source_bytes':len(raw),'compressed':compress}
        for p in (candidate/'physical-audit').rglob('*'):
            if p.is_file(): copy(p,Path('physical-audit')/p.relative_to(candidate/'physical-audit'))
        for folder in ['verification','precheck','unfilled']:
            for p in (candidate/folder).rglob('*'):
                if p.is_file(): copy(p,Path(folder)/p.relative_to(candidate/folder),p.stat().st_size>1000000 and p.suffix in ['.log','.rpt','.spice'])
        copy(candidate/'export.json',Path('export.json'))
        fill=(ROOT/physical['fill_chain']['official_report']).parent
        for p in fill.rglob('*'):
            if p.is_file():copy(p,Path('comp-fill')/p.relative_to(fill))
        for name,digest in physical['fill_chain']['files_sha256'].items():
            p=ROOT/name;require(sha(p)==digest,'Fill-chain evidence changed')
            copy(p,Path('fill-chain')/name,p.stat().st_size>1000000 and p.suffix in ['.gds','.log','.xml','.json'])
        # Preserve reusable-CLI replay evidence separately from the qualified
        # artifact. Timestamp-different replay bytes are never promoted here.
        supplemental=physical['fill_chain']['supplemental_report']
        if supplemental:
            source_dir=(ROOT/supplemental).parent
            reproduction=source_dir.with_name(source_dir.name+'-replay')/'equivalence.json'
            if reproduction.is_file():
                replay=load(reproduction)
                require(replay.get('passed') is True and replay.get('inputs_unchanged') is True
                        and replay.get('geometry_algorithm_identical') is True
                        and replay.get('labels_unchanged') is True and replay.get('bbox_unchanged') is True
                        and replay.get('non_timestamp_gds_records_identical') is True,
                        'Reusable fill CLI equivalence proof incomplete')
                require(replay['qualified_gds_sha256'] == physical['final_gds_sha256'],
                        'Fill replay references another qualified artifact')
                require(replay['inputs_before'] == replay['inputs_after'], 'Fill replay inputs changed')
                bound=bound_hashes(replay['inputs_before'])
                for field in ['qualified_gds','replayed_gds','generator','script']:
                    p=actual_path(replay[field]).resolve()
                    digest=replay[field+'_sha256']
                    require(sha(p) == digest == bound.get(str(p)), 'Fill replay input binding differs: '+field)
                require(replay['xor_layers'] and all(row['unchanged'] is True for row in replay['xor_layers']),
                        'Fill replay changes layer geometry')
                require(all(row['type'] in ['BGNLIB','BGNSTR'] and row['difference'] == 'creation/modification timestamps only'
                            for row in replay['changed_gds_records']), 'Fill replay changed a nontimestamp GDS record')
                copy(reproduction,Path('fill-reproduction/equivalence.json'))
                for name in sorted(bound):
                    p=Path(name)
                    if p.is_relative_to(ROOT) and sha(p) != physical['final_gds_sha256']:
                        copy(p,Path('fill-reproduction')/relative(p),p.stat().st_size>1000000 and p.suffix in ['.gds','.json'])
        sta=one(run,'*-openroad-stapostpnr');state=load(sta/'state_in.json')
        for p in [run/'resolved.json',run/'final/metrics.json']:
            copy(p,Path('run')/p.name)
        for recovery in sorted((ROOT/'build/regions-evidence').glob(run.name+'-monitor-recovery-*')):
            completion=load(recovery/'completion.json')
            require(completion.get('native_flow_terminal') is True and completion.get('log_sha256')==sha(recovery/'container.log'), 'Recovered native log is incomplete or changed')
            for name in ('recovery.json','container.log','completion.json'):
                p=recovery/name
                if p.is_file():
                    copy(p,Path('monitoring-recovery')/recovery.name/name,p.stat().st_size>1000000)
        for folder in ['magic-drc','klayout-drc','netgen-lvs']:
            directory=one(run,'*-'+folder)
            copy(directory/'state_out.json',Path(folder)/'state_out.json')
            for p in (directory/'reports').rglob('*'):
                if p.is_file():copy(p,Path(folder)/'reports'/p.relative_to(directory/'reports'),p.stat().st_size>1000000)
        for corner,value in state['spef'].items():copy(actual_path(value),Path('spef')/(corner.replace('*','all')+'.spef'),True)
        copy(actual_path(state['sdc']),Path('sta/routed.sdc'))
        for p in sta.rglob('*'):
            if p.is_file() and p.suffix in ['.rpt','.json']:copy(p,Path('sta')/p.relative_to(sta),p.stat().st_size>1000000)
        for kind,pattern in [('raw-routed.gds','*-klayout-streamout/*.klayout.gds'),('raw-routed.lef','*-magic-writelef/*.lef'),('routed.pnl.v','*-openroad-fillinsertion/*.pnl.v'),('synthesis.nl.v','*-yosys-synthesis/*.nl.v')]:
            copy(one(run,pattern),Path('implementation')/kind)
        routed=ROOT/'build/rtl'/run.name
        for p in routed.iterdir():
            if p.is_file() and p.suffix in ['.json','.log']:copy(p,Path('routed-tests')/p.name)
        for label,p in digital.items():
            copy(p,Path('digital')/(label+'-summary.json'))
        # Preserve every mandatory suite, including the separate seeded RTL
        # and host tests, with the exact executed source and raw report hashes.
        for name,digest in physical['digital_tests']['files_sha256'].items():
            p=ROOT/name;require(sha(p)==digest,'Digital source/evidence changed: '+name)
            copy(p,Path('digital/all-suites')/name,p.stat().st_size>1000000 and p.suffix in ['.json','.log','.v','.sv'])
        # Keep the exact selected synthesis harness. All RTL suite logs are
        # already archived from the selected immutable summary above.
        for p in digital['actual-synthesis'].parent.iterdir():
            if p.is_file() and p.suffix in ['.json','.log','.py','.v']:copy(p,Path('digital/actual-synthesis')/p.name,p.stat().st_size>1000000)
        copy(ROOT/'tools/test_regions_mapped.py',Path('digital/actual-synthesis/test_regions_mapped.py'))
        clock=(ROOT/physical['clock_audit']['summary']).parent
        for name,digest in physical['clock_audit']['report_sha256'].items():
            p=clock/name;require(sha(p)==digest,'Clock report changed');copy(p,Path('clock-audit')/name,p.stat().st_size>1000000)
        for name,digest in physical['post_grt_design_repair']['files_sha256'].items():
            p=ROOT/name;require(sha(p)==digest,'Post-GRT repair evidence changed: '+name)
            copy(p,Path('post-grt-design-repair')/name,p.stat().st_size>1000000)
        for name,digest in physical['detailed_route_ordering']['files_sha256'].items():
            p=ROOT/name;require(sha(p)==digest,'DRT ordering evidence changed')
            copy(p,Path('detailed-route-ordering')/name,p.stat().st_size>1000000)
        for name,digest in physical['post_grt_hold_policy']['files_sha256'].items():
            p=ROOT/name;require(sha(p)==digest,'Stage45 hold-policy evidence changed: '+name)
            copy(p,Path('post-grt-hold-policy')/name,p.stat().st_size>1000000)
        for name,digest in physical['local_routing_capacity']['files_sha256'].items():
            p=ROOT/name;require(sha(p)==digest,'Local routing-capacity evidence changed: '+name)
            copy(p,Path('local-routing-capacity')/name,p.stat().st_size>1000000)
        for name,digest in physical['row_phase']['files_sha256'].items():
            p=ROOT/name;require(sha(p)==digest,'Row-phase source/evidence changed: '+name)
            copy(p,Path('row-phase')/name,p.stat().st_size>1000000)
        for name,digest in physical['boundary_taps']['files_sha256'].items():
            p=ROOT/name;require(sha(p)==digest,'Boundary-tap source/evidence changed: '+name)
            copy(p,Path('boundary-taps')/name,p.stat().st_size>1000000)
        for name,digest in physical['region_audit']['files_sha256'].items():
            p=ROOT/name; require(sha(p)==digest,'Region evidence changed'); copy(p,Path('regions')/name,p.stat().st_size>1000000 and p.suffix in ['.odb','.v','.json'])
        for name,digest in physical['halfduplex_analog']['files_sha256'].items():
            p=ROOT/name;require(sha(p)==digest,'Analog evidence changed')
            if p.name!='wave.dat':copy(p,Path('halfduplex-analog')/name,p.stat().st_size>1000000)
        # Waveform hashes are preserved; large raw waves stay in local ignored build.
        pkg=ROOT/'experiments/halfduplex-phy'
        for p in pkg.rglob('*'):
            if p.is_file() and not {'build','__pycache__'} & set(p.relative_to(pkg).parts):copy(p,Path('halfduplex-macro-package')/p.relative_to(pkg),p.stat().st_size>1000000)
        for name in physical['candidate_sha256']:
            p=candidate/name;dest=stage/name;dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,dest)
        write_json(evidence/'archive-index.json',index)
        summary={'passed':True,'status':'LOCAL_TWO_PIN_GATES_PASSED','target':'ttgf26e','pdk_revision':REVISION,
            'run':relative(run),'frame':physical['frame'],'die_um':physical['die_um'],'analog_pins':2,'gds_sha256':physical['final_gds_sha256'],
            'digital_tests':physical['digital_tests'],
            'timing_corners':9,'digital_counts':physical['digital_counts'],'analog_summary':physical['halfduplex_analog']['measurements'],'official_precheck_tests':12,
            'publication':'Isolated local artifact/evidence bundle only. No root files, repository state or remote settings changed.',
            'limitations':physical['notes']+physical['halfduplex_analog']['limitations'],
            'remaining':['Promote a reviewed separate '+physical['frame']+' regions release with matching docs, canonical macro/rebuild instructions and source manifest.','Verify GitHub artifact/Docs/precheck workflows at the promoted exact commit.','Shuttle integration, post-fill electrical, board/package and silicon qualification.']}
        write_json(evidence/'summary.json',summary)
        hashes={str(p.relative_to(stage)):sha(p) for p in stage.rglob('*') if p.is_file()}
        write_json(stage/'PROVENANCE.json',{'schema':1,'status':'LOCAL_TWO_PIN_GATES_PASSED','bundle_only':True,
            'run':relative(run),'target':'ttgf26e','pdk_revision':REVISION,'root_artifact_sha256':physical['candidate_sha256'],
            'implementation_input_sha256':physical['source_input_sha256'],'historical_input_exceptions':physical['historical_input_exceptions'],
            'evidence_sha256':hashes,'original_prelaunch_receipt_sha256':physical['original_prelaunch_receipt_sha256']})
        check_hashes(root_before,ROOT)
        check_hashes(physical['candidate_sha256'],candidate)
        check_hashes(hashes,stage)
        require(not output.exists(),'Output appeared during archive preparation')
        shutil.move(str(stage),str(output))
    print(json.dumps({'passed':True,'bundle':relative(output),'gds_sha256':physical['final_gds_sha256'],'root_release_unchanged':True},indent=2))


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('run',type=Path);p.add_argument('candidate',type=Path);p.add_argument('output',type=Path)
    p.add_argument('--rtl-summary',type=Path,default=ROOT/'build/rtl/summary.json')
    p.add_argument('--actual-mapped-summary',type=Path,required=True)
    p.add_argument('--check-only',action='store_true');a=p.parse_args()
    run,candidate,output=a.run.resolve(),a.candidate.resolve(),a.output.resolve()
    physical,digital=validate(run,candidate,a.rtl_summary.resolve(),a.actual_mapped_summary.resolve())
    if a.check_only:print(json.dumps({'passed':True,'written':False,'run':run.name},indent=2))
    else:package(run,candidate,output,physical,digital)

if __name__=='__main__':
    try:main()
    except (ValueError,KeyError,OSError,StopIteration) as e:sys.exit('Two-pin candidate packaging refused: '+str(e))
