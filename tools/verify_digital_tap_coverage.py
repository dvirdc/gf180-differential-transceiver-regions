#!/usr/bin/env python3
"""Build immutable final digital-MV tap-coverage evidence. No candidate edits."""
from pathlib import Path
import argparse,hashlib,json,subprocess,sys
ROOT=next(p for p in Path(__file__).resolve().parents if (p/"tools/design_contract.py").is_file() and (p/"physical").is_dir())
sys.path.insert(0,str(ROOT/"tools"));sys.path.insert(0,str(ROOT/"scripts"))
from design_contract import load_contract
from audit_halfduplex_candidate import actual_path
from boundary_tap_acceptance import SOURCES,POLICY,require
MODE="digital-mv-continuous-body-tap-coverage-v1"
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(p):return json.loads(Path(p).read_text())
def rel(p):return str(Path(p).resolve().relative_to(ROOT))
def native(p):
    p=Path(p).resolve();return "/work/"+rel(p)
def binding(p):return {"path":native(p),"sha256":sha(p)}
def save(p,v):
    require(not Path(p).exists(),"refusing overwrite "+str(p));Path(p).write_text(json.dumps(v,indent=2)+"\n")
def one(items,label):
    items=list(items);require(len(items)==1,"missing/ambiguous "+label);return items[0]
def main():
    ap=argparse.ArgumentParser(description=__doc__)
    for name in ("run","candidate","region-audit","prelaunch","design-contract"):ap.add_argument("--"+name,required=True,type=Path)
    a=ap.parse_args()
    for k,v in vars(a).items():setattr(a,k,v.resolve());require(v.resolve().is_relative_to(ROOT),"repository paths required")
    contract=load_contract(a.design_contract);cfg=load(a.run/"resolved.json");pre=load(a.prelaunch)
    require(cfg.get("REGIONS_BOUNDARY_FILLTIES") is True,"enabled mode required")
    require(pre["design_contract"]==contract["_binding"] and pre["run"]==a.run.name,"prelaunch contract/run differs")
    require(Path(__file__).resolve()==ROOT/"tools/verify_digital_tap_coverage.py","production runner must execute bound live source")
    source_names=set(SOURCES)|{"tools/verify_digital_tap_coverage.py","tools/run_librelane.py","physical/boundary_tap_policy.json"}
    for n in source_names:
        require(sha(ROOT/n)==pre["inputs_sha256"].get(n)==contract["other_inputs_sha256"].get(n),"unbound source/policy "+n)
    require(load(ROOT/"physical/boundary_tap_policy.json")==POLICY,"policy differs")
    top=contract["top"];out=a.candidate/"tap-coverage";require(not out.exists(),"fresh coverage directory required")
    stream=one(a.run.glob("*-klayout-streamout/state_in.json"),"native streamout")
    stream_state=load(stream);odb=actual_path(stream_state["odb"]).resolve();deffile=actual_path(stream_state["def"]).resolve()
    source_gds=one(stream.parent.glob("*.klayout.gds"),"native GDS")
    gds=a.candidate/"gds"/(top+".gds");lef=a.candidate/"lef"/(top+".lef")
    export=a.candidate/"export.json";fill=a.candidate/"gds"/(top+"-comp-fill")/"summary.json"
    lvs=a.candidate/"verification/summary.json";precheck=a.candidate/"precheck/summary.json"
    require(gds.is_file() and lef.is_file() and load(lvs).get("passed") is True and load(lvs).get("gds_sha256")==sha(gds)
      and load(precheck).get("passed") is True and load(precheck).get("gds_sha256")==sha(gds),"final filled candidate checks missing")
    require(load(a.region_audit)["input_odb"]["sha256"]==sha(odb),"region audit ODB differs")
    require(len(cfg["CELL_GDS"])==len(cfg["CELL_LEFS"])==1,"single pinned native cell library required")
    libgds=actual_path(cfg["CELL_GDS"][0]);liblef=actual_path(cfg["CELL_LEFS"][0])
    pdk_bindings={"library_gds":cfg["CELL_GDS"][0],"library_lef":cfg["CELL_LEFS"][0],
      "technology_lef":cfg["TECH_LEFS"]["nom_*"],
      "generic_layers":"/pdk/gf180mcuD/libs.tech/klayout/tech/drc/generic_layers.rb",
      "connectivity_rules":"/pdk/gf180mcuD/libs.tech/klayout/tech/drc/connectivity.rb",
      "comp_rules":"/pdk/gf180mcuD/libs.tech/klayout/tech/drc/rule_decks/comp.rb",
      "substrate_rules":"/pdk/gf180mcuD/libs.tech/klayout/tech/lvs/rule_decks/substrate_connections.lvs",
      "lvs_derivations":"/pdk/gf180mcuD/libs.tech/klayout/tech/lvs/rule_decks/general_derivations.lvs",
      "lvs_layers":"/pdk/gf180mcuD/libs.tech/klayout/tech/lvs/rule_decks/layers_definitions.lvs"}
    required={n:ROOT/n for n in source_names}
    required.update({rel(p):p for p in [a.design_contract,a.prelaunch,a.region_audit,a.run/"resolved.json",stream,
      odb,deffile,source_gds,gds,lef,export,fill,lvs,precheck]})
    before={n:sha(p) for n,p in required.items()}
    external={v:sha(actual_path(v)) for v in pdk_bindings.values()}
    out.mkdir()
    save(out/"inputs-before.json",{"repository":before,"external":external})
    readback=out/"final-odb-readback.json"
    read_native=["openroad","-exit","-no_splash","-python",native(ROOT/"tools/read_boundary_taps.py"),native(odb),
       "--report",native(readback),"--persistence-readout"]
    read_argv=[sys.executable,"-B",str(ROOT/"tools/run_librelane.py"),*read_native]
    save(out/"readback-command.json",{"schema_version":1,"argv":read_argv,"native_argv":read_native,
      "input_odb":binding(odb),"reader":binding(ROOT/"tools/read_boundary_taps.py")})
    with (out/"readback.log").open("w") as log:
        completed=subprocess.run(read_argv,cwd=ROOT,stdout=log,stderr=subprocess.STDOUT)
    require(completed.returncode==0 and readback.is_file(),"final ODB readback failed")
    binds={k:binding(p) for k,p in {"final_gds":gds,"source_native_gds":source_gds,"final_odb":odb,"final_def":deffile,
      "final_readback":readback,"region_audit":a.region_audit,"exported_lef":lef,"design_contract":a.design_contract,
      "prelaunch":a.prelaunch,"export_report":export,"fill_report":fill,"final_lvs":lvs,"final_precheck":precheck}.items()}
    for key,value in pdk_bindings.items():binds[key]={"path":value,"sha256":sha(actual_path(value))}
    request={"schema_version":1,"purpose":"final_candidate","top":top,"bindings":binds,
      "helper_sha256":sha(ROOT/"tools/digital_tap_coverage.py"),"interval_sha256":sha(ROOT/"tools/boundary_intervals.py")}
    save(out/"request.json",request)
    native_args=["--precheck-python","-B",native(ROOT/"tools/digital_tap_coverage.py"),"--request",native(out/"request.json"),"--out-dir",native(out)]
    argv=[sys.executable,"-B",str(ROOT/"tools/run_librelane.py"),*native_args]
    save(out/"native-command.json",{"schema_version":1,"argv":argv,"native_argv":native_args,
       "request":binding(out/"request.json"),"helper":binding(ROOT/"tools/digital_tap_coverage.py"),
       "interval":binding(ROOT/"tools/boundary_intervals.py")})
    with (out/"native.log").open("w") as log:
        completed=subprocess.run(argv,cwd=ROOT,stdout=log,stderr=subprocess.STDOUT)
    require(completed.returncode==0 and (out/"geometry.json").is_file() and (out/"coverage.json").is_file(),"native geometric evidence failed")
    after={n:sha(p) for n,p in required.items()}
    require(before==after and external=={v:sha(actual_path(v)) for v in pdk_bindings.values()},"source changed during coverage")
    save(out/"inputs-after.json",{"repository":after,"external":external})
    manifest={"schema_version":1,"mode_id":MODE,"purpose":"final_candidate","run":rel(a.run),
      "design_contract":binding(a.design_contract),"prelaunch":binding(a.prelaunch),"runner":binding(__file__),
      "request":binding(out/"request.json"),"final_readback":binding(readback),
      "readback_command":binding(out/"readback-command.json"),"readback_log":binding(out/"readback.log"),
      "native_command":binding(out/"native-command.json"),"native_log":binding(out/"native.log"),
      "geometry":binding(out/"geometry.json"),"coverage":binding(out/"coverage.json"),
      "inputs_before":binding(out/"inputs-before.json"),"inputs_after":binding(out/"inputs-after.json"),
      "source_unchanged":True,"native_exit_code":0,"readback_exit_code":0,"qualified":False}
    save(out/"manifest.json",manifest)
    print(json.dumps({"manifest":rel(out/"manifest.json"),"sha256":sha(out/"manifest.json"),
      "geometric_status":load(out/"coverage.json").get("status"),"overall_qualified":False}),flush=True)
if __name__=="__main__":main()
