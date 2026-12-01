"""Scoped stage45 buf_1 selection and replayable native-placement evidence."""
from pathlib import Path
import hashlib,json,re
from design_contract import (load_contract,repair_catalogue,counter_m2_enabled,
    COUNTER_M2_PROFILE,local_capacity_settings,validate_counter_m2_env,
    validate_local_capacity_stage,inject_local_capacity_script)
ROOT=Path(__file__).resolve().parents[1]
KEY="REGIONS_POST_GRT_BUF1_HOLD_ONLY"
MODE="buf1_hold_only_native_placement"
STEP="OpenROAD.ResizerTimingPostGRT"
SOURCE_PATHS=(
 "tools/post_grt_hold_policy.py","tools/post_grt_hold_policy.tcl",
 "tools/read_post_grt_hold_policy.py","tools/gf180_regions_flow.py",
 "tools/design_contract.py","tools/boundary_taps.py",
 "scripts/audit_halfduplex_candidate.py","scripts/package_halfduplex_candidate.py")
UPSTREAM={
 "rsz_timing_postgrt.tcl":"17a7b1f4a7bce58cd2e33f6b7fc4a9a822a3332cee8901216184897e437ddec3",
 "common/io.tcl":"c7b28322f0853c7c6ebe6076a454c0baf3d97cc6194c0931eae7bf17a442b80f",
 "common/resizer.tcl":"3a18e9571c3ff083b1e419a1dbf821fc4207c4a697f38352dfb39ff5195c869c",
 "common/dpl.tcl":"4ffaf3a19cbc8bb4bd0bdd933a688defdc343027ee75a7c48645dc1e60750403",
 "common/grt.tcl":"55b64e4725fb0e58e8ca56945f2858e6f0c88c0a183252c682b63f6675e22681",
 "common/set_rc.tcl":"4d338cf468b644652380158db86b35c1966a0797ed891fb24e4bfc3f9384fece",
 "common/dpl_cell_pad.tcl":"29656e8fcbb5fb2dd952242be3c4c0b05bf5192cce0959c08dda9f063b684314",
 "common/set_power_nets.tcl":"ff69f600a97c51387df8a79438ec0a69ec91c3fe338b521f821f286bd1c859ce",
 "common/set_routing_layers.tcl":"7c242c22370546c1c93c542f93ceed6b898f8fe825dbb28b3822b748d5c7d233",
 "common/set_layer_adjustments.tcl":"c6a0080d7b136b5fc9b0698a5dfe9e1b64678b61194a2952b077c90210a5d716",
}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(p):return json.loads(Path(p).read_text())
def save(p,obj):
 with Path(p).open("x") as f:json.dump(obj,f,indent=2,sort_keys=True);f.write("\n")
def require(ok,message):
 if not ok:raise ValueError("HOLD_POLICY: "+message)
def resolve(value,resolver=None):
 if resolver:return Path(resolver(str(value))).resolve()
 text=str(value)
 if text.startswith("/work/"):return (ROOT/text[6:]).resolve()
 if text.startswith("/pdk/") and not Path(text).exists():return (ROOT.parent/"toolchain/pdk"/text[5:]).resolve()
 return (Path(text) if Path(text).is_absolute() else ROOT/text).resolve()
def relative(p):return str(Path(p).resolve().relative_to(ROOT))
def bind(p):return {"path":relative(p),"sha256":sha(p)}

# Exact native profiles only. The existing zero branch deliberately retains
# its previous acceptance behavior; the new reserve is narrower.
M2_RESERVE_PROFILE = "native_metal2_reserve_10pct"
M2_RESERVE_VECTOR = [0,0.10,0,0,0]
M2_RESERVE_ENV_FILE = "native-routing-env.tcl"
M2_RESERVE_SCALARS = {
 "GRT_ADJUSTMENT":0, "GRT_MACRO_EXTENSION":0, "GRT_OVERFLOW_ITERS":500,
}
M2_RESERVE_LAYERS = {
 "RT_MIN_LAYER":"Metal1", "RT_MAX_LAYER":"Metal4",
 "RT_CLOCK_MIN_LAYER":"Metal3", "RT_CLOCK_MAX_LAYER":"Metal4",
}
M2_RESERVE_ABSENT = (
 "REGIONS_LOCAL_METAL2_ADJUSTMENT", "REGIONS_ROUTING_METAL3_ADJUSTMENT",
)
def native_routing_profile(config):
 if counter_m2_enabled(config):
  local_capacity_settings(config)
  return COUNTER_M2_PROFILE
 values=config.get("GRT_LAYER_ADJUSTMENTS",[])
 # Keep exactly the old zero-profile behavior, including native Decimal inputs.
 if [float(x) for x in values]==[0,0,0,0,0]:
  return "native_unreserved"
 require(isinstance(values,(list,tuple)) and len(values)==5
         and all(not isinstance(x,(bool,str)) for x in values)
         and [float(x) for x in values]==M2_RESERVE_VECTOR,
         "unreviewed native routing reserve")
 for key,expected in M2_RESERVE_SCALARS.items():
  actual=config.get(key,0 if key in ("GRT_ADJUSTMENT","GRT_MACRO_EXTENSION") else None)
  require(not isinstance(actual,(bool,str)) and actual is not None and float(actual)==expected,
          "reserve scalar differs: "+key)
 require(config.get("GRT_ALLOW_CONGESTION",False) is False,"reserve allows congestion")
 for key,expected in M2_RESERVE_LAYERS.items():
  require(config.get(key)==expected,"reserve routing layer differs: "+key)
 for key in M2_RESERVE_ABSENT:
  require(config.get(key) is None,"reserve cannot combine custom routing modifier: "+key)
 return M2_RESERVE_PROFILE

def _native_reserve_env_records(text):
 """Parse only canonical TclUtils.escape output, never evaluate Tcl."""
 require(text.endswith("\n") and "\r" not in text,"noncanonical native reserve environment")
 safe=re.compile(r"[\w@%+=:,./-]+",re.ASCII)
 def escape(value):
  if not value:return '""'
  if safe.fullmatch(value):return value
  return '"' + re.sub(r'([\\$"\[])',r'\\\1',value).replace("\n",r"\n") + '"'
 def decode(value):
  if safe.fullmatch(value):return value
  require(value.startswith('"') and value.endswith('"'),"noncanonical native environment value")
  inner=value[1:-1];out=[];i=0
  while i<len(inner):
   char=inner[i]
   if char=="\\":
    i+=1;require(i<len(inner) and inner[i] in '\\$"[n',"noncanonical native environment escape")
    out.append("\n" if inner[i]=="n" else inner[i])
   else:
    require(char not in '$"[',"native environment substitution")
    out.append(char)
   i+=1
  result="".join(out)
  require(escape(result)==value,"noncanonical native environment encoding")
  return result
 records={}
 for line in text[:-1].split("\n"):
  match=re.fullmatch(r"set ::env\(([A-Za-z_][A-Za-z0-9_]*)\) (.+)",line)
  require(match is not None,"unexpected native environment command")
  key,value=match.groups()
  require(key not in records,"duplicate native environment key: "+key)
  records[key]=decode(value)
 return records

def validate_native_reserve_env(text,config):
 profile=native_routing_profile(config)
 require(profile in (M2_RESERVE_PROFILE,COUNTER_M2_PROFILE),"reserve environment without profile")
 if profile==COUNTER_M2_PROFILE:validate_counter_m2_env(text,config)
 records=_native_reserve_env_records(text)
 def words(key):
  require(key in records,"missing native reserve environment: "+key)
  return records[key].split()
 require([float(x) for x in words("GRT_LAYER_ADJUSTMENTS")]==
         ([0,0,0,0,0] if profile==COUNTER_M2_PROFILE else M2_RESERVE_VECTOR),
         "native reserve vector differs")
 for key,expected in {**M2_RESERVE_SCALARS,"GRT_ALLOW_CONGESTION":0}.items():
  require([float(x) for x in words(key)]==[expected],"native reserve scalar differs: "+key)
 for key,expected in M2_RESERVE_LAYERS.items():
  require(words(key)==[expected],"native reserve routing layer differs: "+key)
 for key in M2_RESERVE_ABSENT:
  require(key not in records,"native reserve has custom routing modifier: "+key)

def native_reserve_config_bindings(step,config):
 """The wrapper-selected profile, resolved profile and actual stage must agree."""
 profile=native_routing_profile(config)
 require(profile in (M2_RESERVE_PROFILE,COUNTER_M2_PROFILE),"reserve binding without profile")
 stage=load(Path(step)/"config.json")
 require(native_routing_profile(stage)==profile,"native stage reserve differs")
 pre_path=ROOT/"build"/"regions-evidence"/(Path(step).parent.name+"-inputs.json")
 pre=load(pre_path)
 require(pre.get("run")==Path(step).parent.name and pre.get("recorded_before_flow") is True,
         "reserve prelaunch identity differs")
 selected=resolve(pre["selected_config"])
 require(selected.is_relative_to(ROOT) and selected.is_file()
         and pre["inputs_sha256"].get(relative(selected))==sha(selected),
         "reserve selected config not prelaunch bound")
 require(native_routing_profile(load(selected))==profile,
         "selected prelaunch reserve differs")
 return [pre_path,selected]

def preserve_native_reserve_env(step,config,meta):
 """Capture the native routing environment before readback overwrites _env.tcl."""
 if native_routing_profile(config) not in (M2_RESERVE_PROFILE,COUNTER_M2_PROFILE):return
 step=Path(step); proof=step/"functional_"/"hold-policy"
 text=(step/"_env.tcl").read_text()
 validate_native_reserve_env(text,config)
 bindings=native_reserve_config_bindings(step,config)
 target=proof/M2_RESERVE_ENV_FILE
 with target.open("x") as stream:stream.write(text)
 for path in [target,*bindings]:
  meta["sources"].append(path)
  meta["source_hashes"][str(path)]=sha(path)

def replay_native_reserve_env(step,config,stage_config,files):
 """Fail closed on mixed profiles, missing capture or altered native inputs."""
 selected=native_routing_profile(config)
 actual=native_routing_profile(stage_config)
 if selected=="native_unreserved" and actual=="native_unreserved":return
 require(selected==actual and selected in (M2_RESERVE_PROFILE,COUNTER_M2_PROFILE),"mixed resolved/native routing profiles")
 paths=native_reserve_config_bindings(step,config)
 target=Path(step)/"functional_"/"hold-policy"/M2_RESERVE_ENV_FILE
 validate_native_reserve_env(target.read_text(),config)
 for path in [target,*paths]:
  require(files.get(relative(path))==sha(path),"native reserve evidence unbound: "+relative(path))

# Exact opt-in to a measured 120ps native target; no timing constraint changes.
HOLD_MARGIN_KEY = "GRT_RESIZER_HOLD_SLACK_MARGIN"
HOLD_MARGIN_PROFILE = "native_hold_margin_120ps"
TARGETED_HOLD_KEY = "REGIONS_POST_GRT_TARGETED_HOLD_27"
TARGETED_PHY_TX_KEY = "REGIONS_POST_GRT_TARGETED_HOLD_PHY_TX"
TARGETED_ERROR_COUNTER_KEY = "REGIONS_POST_GRT_TARGETED_HOLD_ERROR0"
def hold_margin_profile(config):
 value=config.get(HOLD_MARGIN_KEY)
 try:
  if value is not None and float(value)==0:return "native_hold_margin_zero"
 except (ValueError,TypeError,OverflowError):pass
 from decimal import Decimal
 import math
 require(isinstance(value,(int,float,Decimal)) and not isinstance(value,bool)
         and math.isfinite(float(value)) and Decimal(str(value))==Decimal("0.12"),"unreviewed native hold margin")
 for key in ("GRT_RESIZER_HOLD_REPAIR_TNS_PCT","GRT_RESIZER_HOLD_MAX_UTIL_PCT"):
  require(config.get(key) is None,"120ps hold profile has optional override: "+key)
 return HOLD_MARGIN_PROFILE

def targeted_hold_enabled(config):
 value=config.get(TARGETED_HOLD_KEY,False)
 require(type(value) is bool,"targeted hold selector must be boolean")
 phy_tx=config.get(TARGETED_PHY_TX_KEY,False)
 require(type(phy_tx) is bool,"PHY TX hold selector must be boolean")
 require(not phy_tx or value,"PHY TX hold requires existing 27-target extension")
 error_counter=config.get(TARGETED_ERROR_COUNTER_KEY,False)
 require(type(error_counter) is bool,"error counter hold selector must be boolean")
 require(not error_counter or phy_tx,"error counter hold requires existing PHY TX extension")
 if value:
  require(config.get(KEY) is True,"targeted hold requires existing buf1 policy")
  require(hold_margin_profile(config)==HOLD_MARGIN_PROFILE,"targeted hold requires ordinary 120ps profile")
 return value

def preserve_targeted_hold_env(step,config,meta):
 if not targeted_hold_enabled(config):return
 from post_grt_targeted_hold import preserve_native_env
 preserve_native_env(step,config,meta)

def hold_margin_config_bindings(step,config):
 """Bind opt-in to selected prelaunch, same-run resolved and native config."""
 profile=hold_margin_profile(config);step=Path(step)
 native=hold_margin_profile(load(step/"config.json"))
 if profile==native=="native_hold_margin_zero":return []
 require(profile==native==HOLD_MARGIN_PROFILE,"mixed resolved/native hold margin profiles")
 run=step.parent;resolved_path=run/"resolved.json"
 require(hold_margin_profile(load(resolved_path))==HOLD_MARGIN_PROFILE,"resolved hold margin differs")
 pre_path=ROOT/"build"/"regions-evidence"/(run.name+"-inputs.json");pre=load(pre_path)
 require(pre.get("run")==run.name and pre.get("recorded_before_flow") is True,"hold margin prelaunch identity differs")
 selected=resolve(pre["selected_config"])
 require(selected.is_relative_to(ROOT) and selected.is_file()
         and pre["inputs_sha256"].get(relative(selected))==sha(selected),"hold margin selected config not prelaunch bound")
 require(hold_margin_profile(load(selected))==HOLD_MARGIN_PROFILE,"selected prelaunch hold margin differs")
 return [pre_path,selected,resolved_path]

def verify_native_hold_margin_log(log,config):
 """Prove the actual native command without evaluating Tcl."""
 if hold_margin_profile(config)=="native_hold_margin_zero":return
 import shlex
 lines=log.splitlines();calls=[]
 for i,line in enumerate(lines):
  if line.startswith("+ repair_timing "):
   try:argv=shlex.split(line[2:])
   except ValueError as exc:raise ValueError("HOLD_POLICY: malformed native repair command") from exc
   calls.append((i,argv))
 setups=[(i,a) for i,a in calls if "-setup" in a];holds=[(i,a) for i,a in calls if "-hold" in a]
 require(len(calls)==2 and len(setups)==len(holds)==1,"120ps profile requires exactly one setup and hold command")
 si,setup=setups[0];hi,hold=holds[0]
 require(len(hold)==9 and hold[:3]==["repair_timing","-verbose","-hold"]
         and hold[3::2]==["-setup_margin","-hold_margin","-max_buffer_percent"],"120ps native hold command differs")
 for value,expected in zip(hold[4::2],(0.025,0.12,50)):
  try:actual=float(value)
  except ValueError as exc:raise ValueError("HOLD_POLICY: invalid native hold command number") from exc
  require(actual==expected,"120ps native hold command number differs")
  if expected==0.12:
   from decimal import Decimal
   require(Decimal(value)==Decimal("0.12"),"unreviewed native hold margin spelling")
 require(setup.count("-setup_margin")==1 and setup.index("-setup_margin")+1<len(setup)
         and float(setup[setup.index("-setup_margin")+1])==0.025,"native setup margin differs")
 positions={}
 for label,marker in MARKERS.items():
  places=[i for i,line in enumerate(lines) if line==marker]
  require(len(places)==1,"missing/duplicate hold margin policy marker: "+label);positions[label]=places[0]
 require(si<positions["before"]<positions["after"]<hi<positions["final"],"native hold margin command/policy order differs")

def check_config(config):
 require(config.get(KEY) is True,"selector disabled")
 hold_margin_profile(config)
 targeted_hold_enabled(config)
 expected={"GRT_RESIZER_FIX_HOLD_FIRST":False,"GRT_RESIZER_RUN_GRT":True,
           "GRT_ALLOW_CONGESTION":False,"GRT_RESIZER_ALLOW_SETUP_VIOS":False,
           "GRT_OVERFLOW_ITERS":500,"GRT_RESIZER_SETUP_SLACK_MARGIN":0.025,
           "GRT_RESIZER_HOLD_MAX_BUFFER_PCT":50,
           "GRT_RESIZER_SETUP_MAX_BUFFER_PCT":50}
 for k,v in expected.items():
  actual=config.get(k)
  require((actual is v) if isinstance(v,bool) else actual is not None and float(actual)==v,"native control differs: "+k)
 native_routing_profile(config)
def check_sources(contract):
 for name in SOURCE_PATHS:
  require(contract["other_inputs_sha256"].get(name)==sha(ROOT/name),"source not contract-bound: "+name)
def inject_hold_policy(core,proof,catalogue,helper,targeted=None):
 """Only add policy/observability hooks around the existing native call chain."""
 for value in (proof,catalogue,helper):
  require(not any(x in str(value) for x in "{}\n\r"),"unsupported Tcl source path")
 begin="read_current_odb"
 pair="log_cmd repair_timing {*}$setup_args\n    log_cmd repair_timing {*}$hold_args"
 dpl="source $::env(SCRIPTS_DIR)/openroad/common/dpl.tcl"
 require(core.count(begin)==1 and core.count(pair)==1 and core.count(dpl)==1
         and core.count("write_views")==1,"pinned native call anchors differ")
 require("functional_assign_new_cells\n"+dpl in core,"native ownership reconciliation missing")
 text=core.replace(begin,begin+"\nset ::hp_dir {"+str(proof)+"}\nset ::hp_catalogue {"+str(catalogue)+"}\nsource {"+str(helper)+"}\nhp_begin")
 if targeted is not None:
  require(set(targeted)=={"initial","repair"} and all(isinstance(x,str) and x for x in targeted.values()),"targeted injection shape differs")
  text=text.replace("\nhp_begin","\nhp_begin\n"+targeted["initial"],1)
 tail="\n    hp_after_hold"
 if targeted is not None:tail="\n    "+targeted["repair"]+tail
 text=text.replace(pair,"log_cmd repair_timing {*}$setup_args\n    hp_select\n    log_cmd repair_timing {*}$hold_args"+tail)
 text=text.replace(dpl,"hp_checkpoint\n"+dpl+"\nhp_after_dpl")
 return text.replace("write_views","hp_finish\nwrite_views")
def prepare_hold_policy(step,config,upstream,core,scripts):
 check_config(config)
 require(config.get("DESIGN_CONTRACT") and config.get("REGIONS_REPAIR_LIBRARY_CATALOGUE"),"missing contract/catalogue")
 contract=load_contract(str(config["DESIGN_CONTRACT"]));check_sources(contract)
 catalogue=Path(str(config["REGIONS_REPAIR_LIBRARY_CATALOGUE"])).resolve()
 data,cat_files,libraries=repair_catalogue(catalogue,contract)
 actual={str(Path(str(p)).resolve()) for entries in config["CELL_LIBS"].values() for p in entries}
 require(actual==set(libraries),"actual CELL_LIBS differ")
 require(sha(upstream)==UPSTREAM["rsz_timing_postgrt.tcl"],"native stage45 source changed")
 folder=Path(step)/"functional_"/"hold-policy";folder.mkdir(parents=True)
 sources=[ROOT/n for n in SOURCE_PATHS]+[Path(contract["_binding"]["path"]),*[ROOT/n for n in cat_files]]
 if hold_margin_profile(config)==HOLD_MARGIN_PROFILE:
  sources.extend(hold_margin_config_bindings(step,config))
 for name,digest in UPSTREAM.items():
  src=Path(scripts)/name;require(sha(src)==digest,"native source changed: "+name)
  dst=folder/("upstream-"+name.replace("/","-"));dst.write_bytes(src.read_bytes());sources.append(dst)
 core_path=folder/"reconciled-native.tcl";core_path.write_text(core);sources.append(core_path)
 targeted=None
 if targeted_hold_enabled(config):
  from post_grt_targeted_hold import prepare_extension,injection
  sources.extend(prepare_extension(step,config,contract))
  targeted=injection(step)
 text=inject_hold_policy(core,folder,catalogue.with_suffix(".tcl"),ROOT/"tools/post_grt_hold_policy.tcl",targeted)
 return text,{"contract":contract,"sources":sources,"source_hashes":{str(p):sha(p) for p in sources},"libraries":libraries}

PREFIX = "gf180mcu_fd_sc_mcu7t5v0__"
ALLOWED = PREFIX + "buf_1"
MARKERS = {
    "before": "POST_GRT_HOLD_POLICY_BEFORE",
    "after": "POST_GRT_HOLD_POLICY_AFTER allowed=" + ALLOWED,
    "final": "POST_GRT_HOLD_POLICY_PRE_FINAL_GRT",
}

def parse_report(text):
    require(text.count("Don't Use Cells:") == 1, "missing/duplicate dont-use report")
    tail = text.split("Don't Use Cells:", 1)[1].splitlines()
    exclusions = []
    for line in tail:
        if not line.strip():
            continue
        if line == "  none":
            break
        match = re.fullmatch(r"  ([^\s]+)", line)
        if match:
            exclusions.append(match[1])
        else:
            break
    require(len(exclusions) == len(set(exclusions)), "duplicate exclusions")
    chosen = re.findall(r"(?m)^([^\s]+) is the buffer chosen for hold fixing\s*$", text)
    require(len(chosen) == 1 and "Hold Buffer Report:" in text, "missing/duplicate hold choice")
    require(text.count("Buffer Report:") == 2, "unexpected buffer report sections")
    table = text.split("Buffer Report:", 1)[1].split("Hold Buffer Report:", 1)[0]
    active = re.findall(r"(?m)^([^\s]+)\s+[-+0-9.]", table)
    require(active and len(active) == len(set(active)), "empty/duplicate active buffer table")
    counts = re.findall(r"There are ([0-9]+) buffers that are not marked as dont-use", table)
    require(len(counts) == 1 and int(counts[0]) == len(active), "active buffer count differs")
    return {"dont_use": sorted(exclusions), "active_buffers": sorted(active), "hold_buffer": chosen[0]}

def verify_policy_reports(log, catalogue):
    positives = {k for k,v in catalogue["masters"].items() if v["positive_buffer"] is True}
    require(len(positives) == 28 and ALLOWED in positives, "pinned catalogue differs")
    excluded = positives - {ALLOWED}
    lines = re.sub(r"\x1b\[[0-9;]*m", "", log).splitlines()
    positions = {}
    for phase, marker in MARKERS.items():
        hits = [i for i,line in enumerate(lines) if line == marker]
        require(len(hits) <= 1, "duplicate " + phase + " marker")
        if hits:
            positions[phase] = hits[0]
    require("before" in positions and "after" in positions, "incomplete policy application")
    require("final" in positions, "missing pre-final-GRT policy report")
    phases = [p for p in ("before","after","final") if p in positions]
    require([positions[p] for p in phases] == sorted(positions.values()), "policy markers reordered")
    reports = {}
    for n,phase in enumerate(phases):
        end = positions[phases[n+1]] if n+1<len(phases) else len(lines)
        reports[phase] = parse_report("\n".join(lines[positions[phase]+1:end]))
    before = set(reports["before"]["dont_use"])
    expected_baseline = {PREFIX+"mux2_1",PREFIX+"oai33_2"}
    require(expected_baseline <= before and ALLOWED not in before, "baseline exclusions unavailable/changed")
    for phase in phases[1:]:
        record = reports[phase]
        require(set(record["dont_use"]) == before | excluded, phase + " exclusions are not exact additive union")
        require(record["active_buffers"] == [ALLOWED], phase + " active buffers differ")
        require(record["hold_buffer"] == ALLOWED, phase + " selected hold buffer differs")
    return {"schema_version":1, "observation_phase":"post_DPL_pre_final_GRT",
            "policy_application_verified":True, "final_policy_verified":"final" in reports,
            "allowed_new_master":ALLOWED, "added_dont_use":sorted(excluded), "reports":reports}


def cells(snapshot):
 rows=snapshot["instances"];result={x["name"]:x for x in rows}
 require(len(result)==len(rows),"duplicate instance names");return result
def without(obj,keys):return {k:v for k,v in obj.items() if k not in keys}
def inventory(value,phase):
 require(set(value)=={"schema_version","phase","instances"} and value["schema_version"]==1 and value["phase"]==phase,"inventory schema")
 rows=value["instances"];require(rows==sorted(rows) and all(isinstance(x,list) and len(x)==2 and all(isinstance(v,str) for v in x) for x in rows),"inventory rows")
 result=dict(rows);require(len(result)==len(rows),"duplicate inventory instance");return result
def family_equal(a,b,catalogue):
 if a==b:return True
 m=catalogue["masters"]
 return a in m and b in m and not m[a]["exact_master_only"] and not m[b]["exact_master_only"] and m[a]["family_id"]==m[b]["family_id"]
def logical_origins(s,catalogue,names,added=()):
 """Replay native buffer-collapse semantics and actual multidriver sets."""
 inst=cells(s);nets={n[0]:n for n in s["nets"]};ports={p[0]:p for p in s["ports"]}
 cache={};multi={}
 for name,n in nets.items():
  if n[1] in ("POWER","GROUND"):continue
  drivers=[]
  for cell,pin in n[3]:
   direction=s["pin_types"][cell][pin][0]
   if direction in ("OUTPUT","INOUT"):drivers.append(("cell",cell,pin,direction))
  for port in n[4]:
   if ports[port][1] in ("INPUT","INOUT"):drivers.append(("port",port,ports[port][1]))
  if len(drivers)>1:
   require(all(d[-1]=="INOUT" for d in drivers),"digital multiple-driver net "+name)
   multi[name]=sorted(drivers)
 def origin(name,seen=frozenset()):
  if name is None:return ("unconnected",)
  if name in cache:return cache[name]
  require(name not in seen,"positive-buffer loop")
  n=nets[name]
  if n[1] in ("POWER","GROUND"):return ("supply",name,n[1])
  sources=[]
  for cn,pin in n[3]:
   direction=s["pin_types"][cn][pin][0];cell=inst[cn]
   master=catalogue["masters"].get(cell["master"],{})
   if direction=="OUTPUT":
    if master.get("constant") is not None:sources.append(("constant",str(master["constant"])))
    elif master.get("positive_buffer"):
     sources.append(origin(dict(cell["pins"])[master["input_pin"]],seen|{name}))
    else:sources.append(("cell",cn,pin))
   elif direction=="INOUT":sources.append(("bidirectional",cn,pin))
  for pn in n[4]:
   if ports[pn][1] in ("INPUT","INOUT"):sources.append(("port",pn,ports[pn][1]))
  result=("undriven",name) if not sources else sources[0] if len(sources)==1 else ("multidriver",tuple(sorted(sources,key=repr)))
  cache[name]=result;return result
 for name in added:
  cell=inst[name];master=catalogue["masters"][cell["master"]]
  source=origin(dict(cell["pins"])[master["input_pin"]])
  require(source[0] in ("cell","port","constant","supply"),"undriven/disconnected/multidriver added buffer "+name)
 records={}
 for name in names:
  pins=[]
  for pin,net in inst[name]["pins"]:
   direction=s["pin_types"][name][pin][0]
   pins.append((pin,direction,origin(net)) if direction in ("INPUT","INOUT") else (pin,direction))
  records[name]=sorted(pins,key=repr)
 top=[]
 for p in s["ports"]:
  top.append((p[0],p[1],origin(p[3])) if p[1] in ("OUTPUT","INOUT") else (p[0],p[1]))
 return records,sorted(top,key=repr),multi
def inside(a,b):return a[0]<=b[0]<b[2]<=a[2] and a[1]<=b[1]<b[3]<=a[3]
def overlap(a,b):return max(a[0],b[0])<min(a[2],b[2]) and max(a[1],b[1])<min(a[3],b[3])
def validate_geometry(s):
 rows=s["rows"];regions={r[0]:r for r in s["regions"]}
 require(len(rows)==len({r["name"] for r in rows}),"duplicate rows")
 fences={}
 for g in s["groups"]:
  require(g[1] in regions and len(regions[g[1]][2])==1,"invalid fence")
  fences[g[0]]=regions[g[1]][2][0]
 require(len(fences)==7,"seven fences required")
 used={r["name"]:[] for r in rows}
 for c in s["instances"]:
  if c["master_type"]=="BLOCK":continue
  require(c["placed"] is True,"unplaced output cell")
  box=c["bbox"];choices=[r for r in rows if inside(r["bbox"],box)]
  require(len(choices)==1,"no unique native row for "+c["name"]);row=choices[0]
  x,y=row["origin"];master=s["masters"][c["master"]]
  require(row["spacing"]==row["site_width"]==1120 and row["site_height"]==7840 and row["direction"]=="HORIZONTAL" and row["orientation"] in ("R0","MX"),"unsupported row")
  require(box[1]==y and box[3]-box[1]==7840 and (box[0]-x)%1120==0 and (box[2]-box[0])%1120==0 and box[2]-box[0]==master["width"],"off-site/width")
  require(master["height"]==7840 and master["site"]==row["site"],"master/site")
  require(c["orientation"] in (("R0","MY") if row["orientation"]=="R0" else ("MX","R180")),"row polarity")
  owners=[n for n,b in fences.items() if inside(b,box)]
  require(len(owners)==1 and (c["group"]==owners[0] or (c["group"] is None and c["master_type"] in ("CORE_WELLTAP","CORE_SPACER","ENDCAP_PRE","ENDCAP_POST","CORE_ANTENNACELL"))),"fence ownership")
  require(not any(overlap(box,o[1]) for o in s["blockages"]),"blockage overlap")
  used[row["name"]].append((box[0],box[2],c["name"]))
 for intervals in used.values():
  seq=sorted(intervals)
  require(all(a[1]<=b[0] for a,b in zip(seq,seq[1:])),"cell overlap")
 return True
def validate_snapshots(raw,before,after,catalogue):
 original,assigned,output=[raw[k]["snapshot"] for k in ("input","assigned","output")]
 a,b,c=map(cells,(original,assigned,output));old=set(a);added=set(b)-old
 before=inventory(before,"before-hold");after=inventory(after,"after-hold")
 require(old<=set(before)<=set(after)==set(b)==set(c),"original/repair inventory changed")
 require(after=={n:v["master"] for n,v in b.items()},"assigned masters differ from post-hold")
 hold_added=set(after)-set(before)
 require(all(after[n]==ALLOWED for n in hold_added),"non-buf1 hold insertion")
 require(all(catalogue["masters"].get(b[n]["master"],{}).get("positive_buffer") is True for n in added),"nonpositive native insertion")
 for n in before:require(family_equal(before[n],after[n],catalogue),"unverified hold resize")
 resized=[]
 for label,s,inst in (("assigned",assigned,b),("output",output,c)):
  for key in ("dbu_per_um","die","core","rows","ports","regions","block_properties","boundary_properties","blockages","via_definitions","identity_evidence"):
   require(original[key]==s[key],label+" changed "+key)
  require([[*g[:3],[n for n in g[3] if n in old]] for g in s["groups"]]==original["groups"],"original groups changed")
  for master in set(original["masters"]) & set(s["masters"]):
   require(original["masters"][master]==s["masters"][master],"original master geometry changed")
  for n in old:
   allow={"pins"} if a[n]["fixed"] else {"pins","origin","location","orientation","bbox","master"}
   require(without(a[n],allow)==without(inst[n],allow),"original physical invariant "+n)
   require(family_equal(a[n]["master"],inst[n]["master"],catalogue),"unverified original resize "+n)
   require(original["pin_types"][n]==s["pin_types"][n],"pin types changed")
   pg=lambda rec,types:[p for p in rec["pins"] if types[p[0]][1] in ("POWER","GROUND")]
   require(pg(a[n],original["pin_types"][n])==pg(inst[n],s["pin_types"][n]),"original PG changed")
  require(set(original["specialnets_def"])==set(s["specialnets_def"]),"special-net inventory changed")
  for name,net in original["specialnets_def"].items():
   require(net["clauses"]==s["specialnets_def"][name]["clauses"] and net["connections"]==[p for p in s["specialnets_def"][name]["connections"] if p[0] not in added],"original PG geometry/connections changed")
 for n in old:
  if a[n]["master"]!=b[n]["master"]:resized.append([n,a[n]["master"],b[n]["master"]])
 require(logical_origins(original,catalogue,old)==logical_origins(assigned,catalogue,old,added),"original buffer-collapsed logic/driver sets changed")
 for key in ("nets","pin_types","object_names","masters","specialnets_def","groups"):
  require(assigned[key]==output[key],"native placement/GRT changed repaired "+key)
 for n in b:
  allow=set() if b[n]["fixed"] else {"origin","location","orientation","bbox"}
  require(without(b[n],allow)==without(c[n],allow),"post-repair nonplacement change "+n)
  if n in added:
   for pin,net in c[n]["pins"]:
    typ=output["pin_types"][n][pin][1]
    require(net is not None,"disconnected new pin")
    if typ in ("POWER","GROUND"):
     require((pin in ("VDD","VNW") and net=="VDPWR" and typ=="POWER") or (pin in ("VSS","VPW") and net=="VGND" and typ=="GROUND"),"new PG invalid")
 validate_geometry(output)
 return {"original_instances":len(old),"native_added_instances":len(added),"hold_added_instances":len(hold_added),"hold_added_names":sorted(hold_added),"native_added_names":sorted(added),"equivalent_resizes":resized,"original_logic_and_fixed_pg_preserved":True,"repaired_topology_preserved":True,"native_output_geometry_checked":True}
def native_completion(log):
 require("POST_GRT_HOLD_POLICY_NATIVE_PLACEMENT_COMPLETED" in log and "POST_GRT_HOLD_POLICY_NATIVE_GRT_COMPLETED" in log,"missing native completion")
 require("[ERROR " not in log,"native error")
 parts=log.split("[INFO GRT-0096] Final congestion report:")
 require(len(parts)==3,"expected exactly initial/final full GRT")
 tables=[]
 for part in parts[1:]:
  rows=re.findall(r"(?m)^(Metal[1-4]|Total)\s+\d+\s+\d+\s+[\d.]+%\s+(\d+)\s*/\s*(\d+)\s*/\s*(\d+)",part)
  require([x[0] for x in rows[:5]]==["Metal1","Metal2","Metal3","Metal4","Total"] and all(int(v)==0 for x in rows[:5] for v in x[1:]),"nonzero/incomplete native GRT")
  tables.append(rows[:5])
 return tables
def validate_hold_policy_receipt(step,config,contract,resolve_path=None,*,require_completed_state=True):
 step=resolve(step,resolve_path);proof=step/"functional_"/"hold-policy";receipt_path=step/"functional_hold_policy_receipt.json"
 targeted=targeted_hold_enabled(config)
 if not targeted:
  require(not (proof/"targeted-hold").exists() and not list(proof.glob("target*")),"disabled targeted profile has evidence")
 require(step.is_relative_to(ROOT) and step.name.endswith("-openroad-resizertimingpostgrt"),"wrong stage")
 if config.get(KEY) is not True:
  require(not receipt_path.exists() and not proof.exists(),"disabled policy has selected-stage evidence")
  return {"passed":True,"enabled":False,"mode":MODE,"receipt":None,"files_sha256":{},"library_files_sha256":{}}
 check_config(config);check_sources(contract)
 receipt=load(receipt_path)
 require(set(receipt)=={"schema_version","step_id","mode","design_contract","input_odb","input_def","output_odb","output_def","source_files_sha256","proof_files_sha256","library_files_sha256"} and receipt["schema_version"]==1 and receipt["step_id"]==STEP and receipt["mode"]==MODE,"receipt schema")
 require(receipt["design_contract"]["sha256"]==contract["_binding"]["sha256"] and resolve(receipt["design_contract"]["path"],resolve_path)==Path(contract["_binding"]["path"]).resolve(),"contract binding")
 files={}
 for category in ("source_files_sha256","proof_files_sha256"):
  require(isinstance(receipt[category],dict) and receipt[category],"empty file map")
  for name,digest in receipt[category].items():
   p=resolve(name,resolve_path);require(not Path(name).is_absolute() and p.is_relative_to(ROOT) and relative(p)==name and sha(p)==digest,"file changed/nonportable: "+name)
   files[name]=digest
 for name in SOURCE_PATHS:require(files.get(name)==sha(ROOT/name),"missing source "+name)
 catalogue=resolve(config["REGIONS_REPAIR_LIBRARY_CATALOGUE"],resolve_path)
 data,catfiles,libraries=repair_catalogue(catalogue,contract,resolve_path)
 require({str(resolve(n,resolve_path)):v for n,v in receipt["library_files_sha256"].items()}==libraries,"library binding")
 for n,h in catfiles.items():require(files.get(n)==h,"catalogue unarchived")
 for name,digest in UPSTREAM.items():
  p=proof/("upstream-"+name.replace("/","-"));require(files.get(relative(p))==digest==sha(p),"upstream changed "+name)
 config_path=step/"config.json";stage_config=load(config_path);check_config(stage_config)
 replay_native_reserve_env(step,config,stage_config,files)
 require(hold_margin_profile(config)==hold_margin_profile(stage_config),"mixed resolved/native hold margin profiles")
 if hold_margin_profile(config)==HOLD_MARGIN_PROFILE:
  for path in hold_margin_config_bindings(step,config):
   require(files.get(relative(path))==sha(path),"hold margin config/prelaunch evidence unbound")
 for key in ("DESIGN_CONTRACT","REGIONS_REPAIR_LIBRARY_CATALOGUE"):
  require(resolve(stage_config[key],resolve_path)==resolve(config[key],resolve_path),"stage config source differs")
 state_in=load(step/"state_in.json")
 pairs={}
 for phase in ("input","output"):
  for kind in ("odb","def"):
   binding=receipt[phase+"_"+kind];p=resolve(binding["path"],resolve_path)
   require(set(binding)=={"path","sha256"} and binding["sha256"]==sha(p) and files.get(relative(p))==sha(p),"state view unbound")
   if phase=="input":require(resolve(state_in[kind],resolve_path)==p,"native input state differs")
   pairs[(phase,kind)]=p
 if require_completed_state:
  state_path=step/"state_out.json";state=load(state_path)
  for kind in ("odb","def"):require(resolve(state[kind],resolve_path)==pairs[("output",kind)],"completed native output detached")
  files[relative(state_path)]=sha(state_path)
 command_path=step/"hold-policy-readback-command.json";command=load(command_path)
 require(set(command)=={"schema_version","argv","reader_sha256","input_files_sha256"} and command["schema_version"]==1 and command["reader_sha256"]==sha(ROOT/"tools/read_post_grt_hold_policy.py"),"readback command schema/source")
 reader_argv=["openroad","-exit","-no_splash","-python",str(ROOT/"tools/read_post_grt_hold_policy.py")]
 for phase in ("input","assigned","output"):
  for kind in ("odb","def"):
   p=proof/("assigned."+kind) if phase=="assigned" else pairs[(phase,kind)]
   reader_argv += ["--"+phase+"-"+kind,str(p)]
 reader_argv += ["--report-dir",str(proof/"readback"),"--contract",str(Path(contract["_binding"]["path"]).resolve())]
 norm_arg=lambda x:str(resolve(x,resolve_path)) if x.startswith("/work/") else x
 require([norm_arg(x) for x in command["argv"]]==reader_argv,"readback argv differs")
 expected_inputs={str(p):sha(p) for p in [*pairs.values(),proof/"assigned.odb",proof/"assigned.def"]}
 require({str(resolve(n,resolve_path)):h for n,h in command["input_files_sha256"].items()}==expected_inputs,"readback native inputs differ")
 import shlex
 commands=[[norm_arg(x) for x in shlex.split(line)] for line in (step/"COMMANDS").read_text().splitlines() if line.strip()]
 generated_path=str(step/"functional_"/"rsz_timing_postgrt.tcl")
 require(len(commands)==2 and commands[1]==reader_argv and commands[0][0]=="openroad" and commands[0][-1]==generated_path,"actual native command chain differs")
 raw={}
 result_path=proof/"readback/result.json";result=load(result_path)
 require(result["reader_sha256"]==sha(ROOT/"tools/read_post_grt_hold_policy.py") and result["design_contract"]==receipt["design_contract"] and set(result["snapshots"])=={"input","assigned","output"},"reader binding")
 for phase,binding in result["snapshots"].items():
  p=proof/"readback"/(phase+".json")
  require(resolve(binding["path"],resolve_path)==p and files.get(relative(p))==binding["sha256"]==sha(p),"readback unbound")
  raw[phase]=load(p)
  for kind in ("odb","def"):
   source=proof/("assigned."+kind) if phase=="assigned" else pairs[(phase,kind)]
   require(resolve(raw[phase][kind]["path"],resolve_path)==source and raw[phase][kind]["sha256"]==sha(source) and files.get(relative(source))==sha(source),"snapshot native source mismatch")
 validate_snapshots(raw,load(proof/"before-hold.json"),load(proof/"after-hold.json"),data)
 log_path=step/"openroad-resizertimingpostgrt.log";log=log_path.read_text()
 verify_policy_reports(log,data);native_completion(log)
 verify_native_hold_margin_log(log,config)
 targeted_injection=None
 if targeted:
  from post_grt_targeted_hold import validate_extension,injection
  validate_extension(step,config,contract,files,raw,load(proof/"before-hold.json"),load(proof/"after-hold.json"),log,resolve_path=resolve_path)
  targeted_injection=injection(step)
 # Recompute actual generated Tcl; archived reconciling prefix is pinned to flow.
 generated=step/"functional_"/"rsz_timing_postgrt.tcl"
 core=(proof/"reconciled-native.tcl").read_text()
 import ast
 flow_tree=ast.parse((ROOT/"tools/gf180_regions_flow.py").read_text())
 reconcile=next(ast.literal_eval(n.value) for n in flow_tree.body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=="RECONCILE_TCL" for t in n.targets))
 upstream=(proof/"upstream-rsz_timing_postgrt.tcl").read_text()
 dpl="source $::env(SCRIPTS_DIR)/openroad/common/dpl.tcl"
 require(core==reconcile+"\n"+upstream.replace(dpl,"functional_assign_new_cells\n"+dpl),"native reconcile script differs")
 expected=inject_hold_policy(core,proof,catalogue.with_suffix(".tcl"),ROOT/"tools/post_grt_hold_policy.tcl",targeted_injection)
 # Native files use /work paths; normalize only repository-root spelling.
 normalize=lambda text:text.replace("/work/",str(ROOT)+"/")
 if counter_m2_enabled(config):
  local_stage,local_files=validate_local_capacity_stage(step,config,contract,resolve_path,
                                                      require_state_out=require_completed_state)
  require(local_stage["step_id"]==STEP,"counter hold local stage differs")
  for name,h in local_files.items():require(files.get(name)==h,"counter hold local evidence unbound: "+name)
  folder=step/"functional_"/"local-capacity"
  require((folder/"native-env.tcl").read_bytes()==(proof/M2_RESERVE_ENV_FILE).read_bytes(),
          "counter hold native environments differ")
  require(normalize((folder/"core.tcl").read_text())==normalize(expected),
          "counter hold inner native policy differs")
  expected=inject_local_capacity_script(expected,folder/"hook.tcl")
 require(normalize(generated.read_text())==normalize(expected),"generated native policy differs")
 anchors=[config_path,step/"state_in.json",step/"_env.tcl",step/"COMMANDS",log_path,generated,proof/"reconciled-native.tcl",result_path,proof/"before-hold.json",proof/"after-hold.json",step/"hold-policy-readback-command.json",step/"hold-policy-readback.log"]
 for p in anchors:require(files.get(relative(p))==sha(p),"missing anchor "+relative(p))
 resolved=step.parent/"resolved.json";files[relative(resolved)]=sha(resolved)
 files[relative(receipt_path)]=sha(receipt_path)
 return {"passed":True,"enabled":True,"mode":MODE,"receipt":bind(receipt_path),"files_sha256":files,"library_files_sha256":libraries}
def write_hold_policy_receipt(step,config,meta,input_odb,input_def,output_odb,output_def):
 step=Path(step);proof=step/"functional_"/"hold-policy"
 require(all(sha(p)==h for p,h in meta["source_hashes"].items()),"source changed during native step")
 sources=[*meta["sources"],step/"functional_"/"rsz_timing_postgrt.tcl",step/"config.json",step/"state_in.json",step/"_env.tcl",step/"COMMANDS",step/"openroad-resizertimingpostgrt.log",step/"hold-policy-readback-command.json",step/"hold-policy-readback.log",input_odb,input_def,output_odb,output_def]
 if counter_m2_enabled(config):
  unused,local_files=validate_local_capacity_stage(step,config,meta["contract"])
  sources.extend(resolve(name) for name in local_files)
 receipt={"schema_version":1,"step_id":STEP,"mode":MODE,"design_contract":meta["contract"]["_binding"],
          "input_odb":bind(input_odb),"input_def":bind(input_def),"output_odb":bind(output_odb),"output_def":bind(output_def),
          "source_files_sha256":{relative(p):sha(p) for p in sources},
          "proof_files_sha256":{relative(p):sha(p) for p in sorted(proof.rglob("*")) if p.is_file()},
          "library_files_sha256":meta["libraries"]}
 save(step/"functional_hold_policy_receipt.json",receipt)
 return validate_hold_policy_receipt(step,config,meta["contract"],require_completed_state=False)
