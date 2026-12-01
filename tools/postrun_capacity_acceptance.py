"""Post-run local-capacity acceptance for a genuinely skipped preliminary GPL.

The implementation and its original prelaunch hashes are unchanged. This
version preserves all five native routing proofs and outside-stage searches.
It only replaces the invalid unconditional environment-file read with strict
no-op evidence, using the pinned upstream early-return implementation.
"""
from pathlib import Path
import json,re
from design_contract import (ROOT,sha,_repair_resolve,_repair_require,
    _local_capacity_env_numbers,local_capacity_settings,validate_local_capacity_stage,
    LOCAL_CAPACITY_STEP_HASHES,COUNTER_M2_PROFILE,COUNTER_M2_KEY,ROUTING_METAL3_KEY)

PINNED_NATIVE = '/nix/store/9k9an9gig3wy8psajmpm2c6pzl9qkiv1-python3-3.13.13-env/lib/python3.13/site-packages/librelane/steps/openroad.py'
PINNED_SHA = 'e74a7d61680e4ec700a1ae6b9ca2c6148b97d3f8c6d670db4b12c57ec65b04db'
PINNED_COPY = 'build/regions-evidence/regions_254-skipio-verifier-01/pinned-openroad.py'

def _placement_proof(step, baseline, config, resolve_path):
    env = step/'_env.tcl'
    if env.is_file():
        _repair_require(_local_capacity_env_numbers(env.read_text(), 'GRT_LAYER_ADJUSTMENTS') == baseline,
                        'GPL routing baseline changed')
        return {str(env.relative_to(ROOT)):sha(env)}
    _repair_require(re.fullmatch(r'\d+-openroad-globalplacementskipio',step.name) is not None,
                    'Missing environment on an executed placement stage')
    _repair_require({p.name for p in step.iterdir()} == {'config.json','state_in.json','state_out.json','runtime.txt'},
                    'Skipped placement has unexpected execution files')
    cfg=json.loads((step/'config.json').read_text())
    template=config.get('FP_DEF_TEMPLATE')
    _repair_require(template is not None and cfg.get('FP_DEF_TEMPLATE') == template,
                    'Skipped placement lacks the pinned template skip condition')
    _repair_require([float(x) for x in cfg['GRT_LAYER_ADJUSTMENTS']] == baseline,
                    'Skipped placement baseline differs')
    _repair_require((step/'state_in.json').read_bytes() == (step/'state_out.json').read_bytes(),
                    'Skipped placement changed native state')
    upstream=_repair_resolve(PINNED_NATIVE,resolve_path)
    copy=ROOT/PINNED_COPY
    _repair_require(sha(upstream)==sha(copy)==PINNED_SHA,'Pinned skip implementation changed')
    flow=step.parent/'flow.log'
    text='I/O pins were loaded from '+template+'. Returning state unaltered…'
    _repair_require(flow.read_text().count(text)==1,'Native skip log missing or duplicated')
    paths=[step/n for n in ['config.json','state_in.json','state_out.json','runtime.txt']]+[flow,copy]
    return {str(p.relative_to(ROOT)):sha(p) for p in paths}

def validate_local_capacity_receipts(run_dir, config, contract, resolve_path=None):
    """Require exactly the five native post-CTS processes; reject upstream hooks."""
    run = _repair_resolve(run_dir, resolve_path)
    settings = local_capacity_settings(config)
    receipts = sorted(run.rglob("functional_local_capacity_receipt.json"))
    hooks = sorted(run.rglob("local-capacity/hook.tcl"))
    if settings is None:
        _repair_require(not receipts and not hooks, "Disabled flow contains a local routing hook")
        return {"passed":True,"enabled":False,"settings":None,"stages":[],"files_sha256":{}}
    _repair_require(len(receipts) == len(hooks) == 5, "Missing or duplicate local routing processes")
    stages, files = [], {}
    for path in receipts:
        stage, stage_files = validate_local_capacity_stage(path.parent, config, contract, resolve_path, True)
        stages.append(stage)
        for name, value in stage_files.items():
            _repair_require(name not in files or files[name] == value, "Conflicting local routing evidence")
            files[name] = value
    _repair_require({x["step_id"] for x in stages} == set(LOCAL_CAPACITY_STEP_HASHES),
                    "Local routing process coverage differs")
    eligible = {p.parent for p in receipts}
    for path in run.rglob("*.log"):
        if path.parent not in eligible:
            text = path.read_text(errors="replace")
            _repair_require("FUNCTIONAL_LOCAL_CAPACITY_APPLY" not in text
                            and "FUNCTIONAL_ROUTING_METAL3_" not in text,
                            "Routing hook activated before/outside eligible native stages")
    if settings.get("profile") == COUNTER_M2_PROFILE:
        for path in run.rglob("_env*.tcl"):
            if path.parent not in eligible:
                _repair_require(COUNTER_M2_KEY not in path.read_text(),
                                "Counter Metal2 selector exposed outside eligible native stages")
        for step in run.glob("*-openroad-globalplacement*"):
            files.update(_placement_proof(step, [0,0,0,0,0], config, resolve_path))
    if settings.get("routing_metal3_adjustment") is not None:
        for path in run.rglob("_env*.tcl"):
            if path.parent not in eligible:
                _repair_require(ROUTING_METAL3_KEY not in path.read_text(),
                                "Routing Metal3 selector exposed outside eligible native stages")
        for step in run.glob("*-openroad-globalplacement*"):
            files.update(_placement_proof(step, [0,0.10,0.07,0,0], config, resolve_path))
    files[str(Path(__file__).resolve().relative_to(ROOT))] = sha(Path(__file__).resolve())
    files["scripts/run_completed_halfduplex_audit.py"] = sha(ROOT/"scripts/run_completed_halfduplex_audit.py")
    return {"passed":True,"enabled":True,"settings":settings,
            "stages":sorted(stages,key=lambda x:x["step_id"]),"files_sha256":dict(sorted(files.items()))}
