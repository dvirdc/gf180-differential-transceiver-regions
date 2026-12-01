#!/usr/bin/env python3
"""Complete digital body-tap geometric subgate. Never overall qualification.

Native extraction uses KLayout only inside build_geometry(). replay_geometry()
uses exact host-readable predicates and boundary_intervals; no EDA imports.
"""
from pathlib import Path
from collections import Counter, defaultdict, deque
from fractions import Fraction as F
from functools import lru_cache
import argparse, hashlib, json, math, re
import boundary_intervals as bi

MODE_ID = "digital-mv-continuous-body-tap-coverage-v1"
SCOPE = "DIGITAL_MV_ALL_STANDARD_CELL_ACTIVE"
SCHEMA = 1
PINNED_PDK_SHA = {
 "technology_lef":"842b186318d53844561af4ec530b4e30d8ba519bcc58d512a363ef255acc7abd",
 "library_gds":"d4313d7cc42fe21e8c6ef7dc11fe8c5b17ef2c6e9e1968ccfa397c8aa7ca0335",
 "library_lef":"47dadf84c21b20f558d043c36271632f07b1c2c2a595b118e2e1050ebb74349b",
 "generic_layers":"f479825c3b9593c3018e4760d1bcfc690ba47ccbb7b4f8cb6dbdba8f2d6f2ad1",
 "connectivity_rules":"26d72515c85eac67e158d169b839e7f22c9f672ea38089e3499d067e8c55d045",
 "comp_rules":"97030747eb619ac41c0294e389a5576a3a109ab007c9c60779b65ff9397ea232",
 "substrate_rules":"d2888c364268352cf5b22d4aa0bf97d9b419c9515c61f5f6005b0aaf20b63c6f",
 "lvs_derivations":"ed9e9b612ffedf6d130e2cf4249784489f6566dfe0c9f705da46c7c1eafc04ce",
 "lvs_layers":"e981f27940d44a46a4eb7645fa4037e8beeef34bf0ffd83be30f0cc4eb30abdc"}
PG = {"VDD":"VDPWR","VNW":"VDPWR","VSS":"VGND","VPW":"VGND"}
METALS = {"Metal1":34,"Metal2":36,"Metal3":42,"Metal4":46}
PAIRS = [(34,35),(35,36),(36,38),(38,42),(42,40),(40,46)]
FEOL = [(21,0),(12,0),(204,0),(22,0),(32,0),(31,0),(30,0),(55,0),(110,5),(23,5)]
GRID = 15000
ROOT = next((p for p in Path(__file__).resolve().parents
             if (p/"physical/design_2pin.json").is_file()),Path.cwd())

def require(ok, msg):
    if not ok: raise ValueError("Digital tap coverage: "+msg)
def digest(value):
    return hashlib.sha256(json.dumps(value,sort_keys=True,separators=(",",":")).encode()).hexdigest()
def sha(path): return hashlib.sha256(Path(path).read_bytes()).hexdigest()
def load(path): return json.loads(Path(path).read_text())
def save(path, value):
    path=Path(path); require(not path.exists(),"refusing overwrite "+str(path))
    path.write_text(json.dumps(value,indent=2,sort_keys=True)+"\n")
def edges(poly):
    for ri,ring in enumerate(bi.rings(poly)):
        for ei,(a,b) in enumerate(zip(ring,ring[1:]+ring[:1])):
            yield ri,ei,a,b
def box(poly):
    pts=poly["hull_nm"]
    return (min(x for x,y in pts),min(y for x,y in pts),max(x for x,y in pts),max(y for x,y in pts))
def rectangle(b):
    x0,y0,x1,y1=b
    require(x0<x1 and y0<y1,"degenerate rectangle")
    return {"hull_nm":[[x0,y0],[x0,y1],[x1,y1],[x1,y0]],"holes_nm":[]}
def box_touch(a,b):
    return max(a[0],b[0])<=min(a[2],b[2]) and max(a[1],b[1])<=min(a[3],b[3])
def box_overlap(a,b):
    return max(a[0],b[0])<min(a[2],b[2]) and max(a[1],b[1])<min(a[3],b[3])
def canonical(poly):
    def ring(r):
        v=[tuple(x) for x in r]
        return min(tuple(v[i:]+v[:i]) for v in (v,list(reversed(v))) for i in range(len(v)))
    return ring(poly["hull_nm"]),tuple(sorted(ring(h) for h in poly.get("holes_nm",[])))
def transform(poly, tr):
    a,b,c,d,x,y=tr
    require(a*d-b*c in (-1,1) and {abs(a)+abs(b),abs(c)+abs(d)}=={1},
            "unsupported transform")
    return {"hull_nm":[[a*u+b*v+x,c*u+d*v+y] for u,v in poly["hull_nm"]],
            "holes_nm":[[[a*u+b*v+x,c*u+d*v+y] for u,v in h] for h in poly.get("holes_nm",[])]}

# Exact scanline predicates for topology/path certificates, including holes.
def cross(a,b): return a[0]*b[1]-a[1]*b[0]
def minus(a,b): return (a[0]-b[0],a[1]-b[1])
def critical_y(a,b):
    ys={F(y) for p in (a,b) for r in bi.rings(p) for x,y in r}
    # Orthogonal shapes have no additional crossing y coordinates.
    ae=[(x,y) for _,_,x,y in edges(a)]
    be=[(x,y) for _,_,x,y in edges(b)]
    if all(x[0]==y[0] or x[1]==y[1] for x,y in ae+be):
        return sorted(ys)
    for x,y in ae:
        u=minus(y,x)
        for z,w in be:
            v=minus(w,z);det=cross(u,v)
            if not det: continue
            t=F(cross(minus(z,x),v),det);h=F(cross(minus(z,x),u),det)
            if 0<t<1 and 0<h<1: ys.add(F(x[1])+t*u[1])
    return sorted(ys)
def horizontal(poly,y):
    xs=[]
    for _,_,a,b in edges(poly):
        if (a[1]>y)!=(b[1]>y):
            xs.append(F(a[0])+(y-a[1])*F(b[0]-a[0],b[1]-a[1]))
    xs.sort();require(len(xs)%2==0,"invalid scanline polygon")
    return list(zip(xs[::2],xs[1::2]))
def rectilinear_rectangle(poly):
    if poly.get("holes_nm") or len(poly["hull_nm"])!=4:return False
    pts=poly["hull_nm"];x0,y0,x1,y1=box(poly)
    return (x0<x1 and y0<y1 and set(map(tuple,pts))=={(x0,y0),(x0,y1),(x1,y0),(x1,y1)}
            and all(a[0]==b[0] or a[1]==b[1] for a,b in zip(pts,pts[1:]+pts[:1])))

def positive_overlap(a,b):
    if not box_overlap(box(a),box(b)): return False
    if rectilinear_rectangle(a) and rectilinear_rectangle(b):return True
    lo=max(box(a)[1],box(b)[1]);hi=min(box(a)[3],box(b)[3])
    ys=sorted({F(lo),F(hi),*(y for y in critical_y(a,b) if lo<y<hi)})
    for y0,y1 in zip(ys,ys[1:]):
        y=(y0+y1)/2
        aa=horizontal(a,y);bb=horizontal(b,y)
        if any(max(x0,u0)<min(x1,u1) for x0,x1 in aa for u0,u1 in bb): return True
    return False
@lru_cache(maxsize=65536)
def orthogonal_line_buckets(rings):
    """Immutable content key; all hull/hole edges, no geometry approximation."""
    buckets={}
    for ring in rings:
        for a,b in zip(ring,ring[1:]+ring[:1]):
            if a[1]==b[1]:key=(0,a[1]);lo,hi=sorted((a[0],b[0]))
            elif a[0]==b[0]:key=(1,a[0]);lo,hi=sorted((a[1],b[1]))
            else:return None
            buckets.setdefault(key,[]).append((lo,hi))
    return {key:tuple(sorted(value)) for key,value in buckets.items()}

def shared_line_overlap(a,b):
    for key in sorted(a.keys()&b.keys()):
        aa,bb=a[key],b[key];i=j=0
        while i<len(aa) and j<len(bb):
            x,y=aa[i];u,v=bb[j]
            if max(x,u)<min(y,v):return True
            if y<=v:i+=1
            else:j+=1
    return False

def positive_edge_contact(a,b):
    if not box_touch(box(a),box(b)): return False
    # Validate and freeze content once per polygon per predicate, not per edge.
    ar=tuple(tuple(map(tuple,r)) for r in bi.rings(a))
    br=tuple(tuple(map(tuple,r)) for r in bi.rings(b))
    aa,bb=orthogonal_line_buckets(ar),orthogonal_line_buckets(br)
    if aa is not None and bb is not None:return shared_line_overlap(aa,bb)
    return any(bi.segment_intersection_kind(x,y,z,w)=="overlap"
               for _,_,x,y in edges(a) for _,_,z,w in edges(b)
               if box_touch((min(x[0],y[0]),min(x[1],y[1]),max(x[0],y[0]),max(x[1],y[1])),
                            (min(z[0],w[0]),min(z[1],w[1]),max(z[0],w[0]),max(z[1],w[1]))))
def contains_polygon(outer,inner):
    a,b=box(outer),box(inner)
    if not (a[0]<=b[0]<=b[2]<=a[2] and a[1]<=b[1]<=b[3]<=a[3]):return False
    if rectilinear_rectangle(outer):return True
    if not all(bi.point_location(v,outer)>=0 for r in bi.rings(inner) for v in r):
        return False
    lo,hi=box(inner)[1],box(inner)[3]
    ys=sorted({F(lo),F(hi),*(y for y in critical_y(outer,inner) if lo<y<hi)})
    for y0,y1 in zip(ys,ys[1:]):
        y=(y0+y1)/2;cover=horizontal(outer,y)
        for lo,hi in horizontal(inner,y):
            end=lo
            for x,z in cover:
                if z<=end: continue
                if x>end: break
                end=max(end,z)
                if end>=hi: break
            if end<hi: return False
    return True

class Index:
    def __init__(self,polys):
        self.polys=polys;self.bins=defaultdict(set)
        for i,p in enumerate(polys):
            for k in self.keys(box(p)): self.bins[k].add(i)
    @staticmethod
    def keys(b):
        return ((x,y) for x in range(b[0]//GRID,b[2]//GRID+1)
                for y in range(b[1]//GRID,b[3]//GRID+1))
    def query(self,b):
        ids=set()
        for k in self.keys(b): ids.update(self.bins.get(k,()))
        return sorted(i for i in ids if box_touch(b,box(self.polys[i])))

def normalize_geometry(g):
    require(g.get("schema_version")==SCHEMA and g.get("mode_id")==MODE_ID
            and g.get("scope")==SCOPE,"unknown geometry schema/scope")
    require(g.get("purpose") in ("final_candidate","diagnostic","fixture"),"unknown purpose")
    require(g["inventory"]["instances"],"empty digital instance inventory")
    require(g["targets"],"empty active inventory")
    for key in ("nwell","dnwell","isosub","lvpwell"):
        for p in g["domains"][key]: bi.validate_polygon(p)
    for ps in g["electrical"]["layers"].values():
        for p in ps: bi.validate_polygon(p)
    for p in g["electrical"]["contacts"]+g["electrical"]["poly2"]: bi.validate_polygon(p)
    for p in g["electrical"]["seeds"]:
        require(p["rail"] in ("VDPWR","VGND") and p["layer"] in METALS.values(),"unknown PG seed")
        bi.validate_polygon(p["polygon"]);bi.validate_polygon(p["native_pin_polygon"])
        require(contains_polygon(p["native_pin_polygon"],p["polygon"]),"seed outside native BTerm shape")
    for p in g["targets"]+g["taps"]: bi.validate_polygon(p["polygon"])
    return g

def verify_inventory(g):
    inv=g["inventory"];masters=inv["masters"];inst=inv["instances"]
    require(len({x["name"] for x in inst})==len(inst),"duplicate digital instance")
    require(set(masters)=={x["master"] for x in inst},"master inventory incomplete/extra")
    actual={x["id"]:x for x in g["targets"]}
    require(len(actual)==len(g["targets"]),"duplicate target ID")
    expected={}
    for row in inst:
        m=masters[row["master"]]
        require(m["geometry_sha256"]==m["library_geometry_sha256"],"altered library cell")
        if not m["targets"]:
            suffix=row["master"].split("__")[-1]
            expected_type=("CORE_WELLTAP" if suffix=="filltie" else "ENDCAP_PRE" if suffix=="endcap"
                           else "CORE_SPACER" if re.fullmatch(r"fill_(1|2|4|8|16|32|64)",suffix) else None)
            require(expected_type is not None and row.get("master_type")==expected_type,
                    "unclassified zero-active native master")
        pins=dict(row["pg_pins"])
        require("VDD" in pins and "VSS" in pins,"missing cell supply pins")
        require(all(pins[k]==v for k,v in PG.items() if k in pins),"incorrect native PG binding")
        for j,t in enumerate(m["targets"]):
            key=row["name"]+"/"+str(j)
            expected[key]={"id":key,"instance":row["name"],"kind":t["kind"],
                           "polygon":transform(t["polygon"],row["transform"])}
    require(set(expected)==set(actual),"missing/extra digital active polygons")
    for key,t in expected.items():
        require(t["kind"] in ("PCOMP","NCOMP") and actual[key]["kind"]==t["kind"]
                and actual[key]["instance"]==t["instance"]
                and canonical(actual[key]["polygon"])==canonical(t["polygon"]),
                "digital active polygon changed/clipped")
    require(set(t["kind"] for t in actual.values())=={"PCOMP","NCOMP"},"empty P/N active class")
    refs=Counter((x["master"],tuple(x["transform"])) for x in inst+inv["excluded_analog"]+inv.get("auxiliary_routing_references",[])+inv.get("fill_references",[]))
    require(refs==Counter((x["master"],tuple(x["transform"])) for x in inv["gds_references"]),
            "GDS/native reference multiset mismatch")
    if g["purpose"]!="fixture":
        native_refs=Counter((x["master"],tuple(x["transform"])) for x in inst+inv["excluded_analog"]+inv["auxiliary_routing_references"])
        require(native_refs==Counter((x["master"],tuple(x["transform"])) for x in inv["source_gds_references"]),"source GDS native inventory differs")
        cert=inv["fill_certification"]
        require(Counter((x["master"],tuple(x["transform"])) for x in inv["fill_references"])==
                Counter({(x["master"],tuple(x["transform"])):x["count"] for x in cert["extra_references"]}),"fill reference certificate differs")
        checks=cert["layer_checks"]
        require(checks["labels_unchanged"] is True and checks["top_bbox_unchanged"] is True,"fill changed labels/bbox")
        for row in checks["geometry"]:
            require(row["removed_empty"] if (row["layer"],row["datatype"])==(22,4) else row["geometry_equal"],"fill changed forbidden layer")
    require(g["purpose"]=="fixture" or len(inv["excluded_analog"])==1,"analog exclusion incomplete")
    return {"digital_instances":len(inst),"digital_masters":len(masters),
            "excluded_analog_instances":len(inv["excluded_analog"]),
            "active_polygons":len(actual),"PCOMP":sum(x["kind"]=="PCOMP" for x in actual.values()),
            "NCOMP":sum(x["kind"]=="NCOMP" for x in actual.values())}

def graph_and_taps(g):
    raw=g["electrical"];layers={int(k):v for k,v in raw["layers"].items()}
    require(set(layers)=={34,35,36,38,42,40,46},"unknown metal stack")
    indexes={k:Index(v) for k,v in layers.items()}
    graph=defaultdict(set);link_count=0
    # Same-layer positive length edge adjacency is conductive; point-only is not.
    for k,polys in layers.items():
        for i,a in enumerate(polys):
            graph[(k,i)]
            for j in indexes[k].query(box(a)):
                if j<=i: continue
                if positive_overlap(a,polys[j]) or positive_edge_contact(a,polys[j]):
                    graph[k,i].add((k,j));graph[k,j].add((k,i));link_count+=1
    for k,l in PAIRS:
        for i,a in enumerate(layers[k]):
            for j in indexes[l].query(box(a)):
                if positive_overlap(a,layers[l][j]):
                    graph[k,i].add((l,j));graph[l,j].add((k,i));link_count+=1
    seeds={rail:set() for rail in ("VDPWR","VGND")}
    for seed in raw["seeds"]:
        k=seed["layer"];ids=indexes[k].query(box(seed["polygon"]))
        hit=[i for i in ids if contains_polygon(layers[k][i],seed["polygon"])]
        require(hit,"native/exported PG pin absent from GDS drawing")
        seeds[seed["rail"]].update((k,i) for i in hit)
    require(all(seeds.values()),"missing source-bound top power pin seed")
    reached={}
    for rail,initial in seeds.items():
        seen=set(initial);q=deque(initial)
        while q:
            for v in graph[q.popleft()]:
                if v not in seen: seen.add(v);q.append(v)
        reached[rail]=seen
    require(not (reached["VDPWR"]&reached["VGND"]),"shorted top supply networks")
    ci=Index(raw["contacts"]);pi=Index(raw["poly2"])
    classes=[];qualified={};tap_counts=Counter()
    wells=g["domains"]["nwell"];wi=Index(wells)
    for tap in g["taps"]:
        tp=tap["polygon"];kind=tap["kind"];require(kind in ("NTAP","PTAP"),"unknown tap")
        body=[i for i in wi.query(box(tp)) if contains_polygon(wells[i],tp)]
        if kind=="NTAP": require(len(body)==1,"tap not wholly in one Nwell")
        else: require(not any(positive_overlap(tp,wells[i]) for i in wi.query(box(tp))),"Psub tap overlaps Nwell")
        rails=set();contact_ids=[]
        for i in ci.query(box(tp)):
            c=raw["contacts"][i]
            # Enclosure remains independently checked by native DRC.
            if not contains_polygon(tp,c): continue
            if any(positive_overlap(c,raw["poly2"][j]) for j in pi.query(box(c))): continue
            contacted=[]
            for j in indexes[34].query(box(c)):
                if positive_overlap(c,layers[34][j]): contacted.append((34,j))
            if not contacted: continue
            contact_ids.append(i)
            for rail in reached:
                if any(node in reached[rail] for node in contacted): rails.add(rail)
        expected="VDPWR" if kind=="NTAP" else "VGND"
        state="both_rail" if len(rails)>1 else "correct" if expected in rails else "wrong_rail" if rails else "unconnected"
        tap_counts[kind+"."+state]+=1
        entry={"id":tap["id"],"kind":kind,"classification":state,"contact_ids":contact_ids,
               "rails":sorted(rails),"well_index":body[0] if kind=="NTAP" else None}
        classes.append(entry)
        if state=="correct": qualified[tap["id"]]=entry
    require(len({t["id"] for t in g["taps"]})==len(g["taps"]),"duplicate tap IDs")
    return qualified,classes,dict(sorted(tap_counts.items())),{
        "nodes":sum(len(v) for v in layers.values()),"positive_connectivity_links":link_count,
        "seed_nodes":{r:[list(x) for x in sorted(v)] for r,v in seeds.items()},
        "reached_nodes":{r:len(v) for r,v in reached.items()}}

def replay_geometry(geometry):
    import time
    started=time.monotonic()
    g=normalize_geometry(geometry)
    print("Coverage normalize seconds",time.monotonic()-started,flush=True)
    inv=verify_inventory(g)
    print("Coverage inventory seconds",time.monotonic()-started,flush=True)
    require(not g["domains"]["dnwell"] and not g["domains"]["isosub"],
            "UNPROVEN unsupported DNWELL/ISOSUB body domain")
    qualified,classes,tcounts,pg=graph_and_taps(g)
    print("Coverage PG graph seconds",time.monotonic()-started,flush=True)
    violations=[]
    for t in classes:
        if t["classification"] in ("wrong_rail","both_rail"):
            violations.append({"kind":"incorrect_body_contact","tap":t["id"],"classification":t["classification"]})
    taps={t["id"]:t for t in g["taps"]};wells=g["domains"]["nwell"];wi=Index(wells)
    ids=sorted(qualified);polys=[taps[i]["polygon"] for i in ids];ti=Index(polys)
    records=[];counts=Counter()
    for target_index,target in enumerate(sorted(g["targets"],key=lambda x:x["id"])):
        if target_index%1000==0: print("Coverage target",target_index,"seconds",time.monotonic()-started,flush=True)
        ap=target["polygon"];kind=target["kind"]
        if kind=="PCOMP":
            ww=[j for j in wi.query(box(ap)) if contains_polygon(wells[j],ap)]
            require(len(ww)==1,"whole PCOMP not in exactly one actual Nwell")
            wid=ww[0]
        else:
            require(not any(positive_overlap(ap,wells[j]) for j in wi.query(box(ap))),"regular NCOMP overlaps Nwell")
            wid=None
        for ri,ei,a,b in edges(ap):
            reach=(min(a[0],b[0])-15001,min(a[1],b[1])-15001,
                   max(a[0],b[0])+15001,max(a[1],b[1])+15001)
            eligible=[]
            for j in ti.query(reach):
                ident=ids[j];q=qualified[ident]
                if ((kind=="PCOMP" and q["kind"]=="NTAP" and q["well_index"]==wid) or
                    (kind=="NCOMP" and q["kind"]=="PTAP")): eligible.append(ident)
            result=bi.evaluate(a,b,[taps[k]["polygon"] for k in eligible])
            rec={"target_id":target["id"],"kind":kind,"ring_index":ri,"edge_index":ei,
                 "a_nm":a,"b_nm":b,"well_index":wid,"eligible_taps":eligible,"euclidean":result}
            if kind=="PCOMP":
                certs=[]
                for ident in eligible:
                    tb=box(taps[ident]["polygon"])
                    hull=(min(a[0],b[0],tb[0]),min(a[1],b[1],tb[1]),
                          max(a[0],b[0],tb[2]),max(a[1],b[1],tb[3]))
                    if contains_polygon(wells[wid],rectangle(hull)): certs.append(ident)
                path=bi.evaluate(a,b,[taps[k]["polygon"] for k in certs])
                rec.update(path_certified_taps=certs,path_certificate=path)
                status="pass_margin" if result["status"]==path["status"]=="pass_margin" else (
                    "fail" if result["status"]=="fail" else "unproven_path_or_threshold")
            else: status=result["status"]
            rec["status"]=status;counts[kind+"."+status]+=1;records.append(rec)
    good=not violations and all(r["status"]=="pass_margin" for r in records)
    final=g["purpose"]=="final_candidate" and g["source_eligibility"].get("final_artifacts_bound") is True
    status="PASS_GEOMETRY" if good else "FAIL_GEOMETRY" if violations or any(
        r["status"]=="fail" for r in records) else "UNPROVEN"
    return {"schema_version":SCHEMA,"mode_id":MODE_ID,"scope":SCOPE,
            "geometry_sha256":digest(g),"production_eligible":bool(final),
            "geometric_pass":good,"status":status,"inventory_counts":inv,
            "tap_counts":tcounts,"tap_classification":classes,"pg_summary":pg,
            "body_domain_policy":"Whole-layout DNWELL/ISOSUB absent; LVPWELL without either marker is regular Psub under pinned LVS; regular Psub is not split by ordinary Nwell.",
            "edge_counts":dict(sorted(counts.items())),"records":records,"violations":violations}


def parse_exported_pg_rectangles(text, rail, sig):
    matches=list(re.finditer(r"\bPIN\s+"+re.escape(rail)+r"\s(.*?)\bEND\s+"+re.escape(rail)+r"\b",text,re.S))
    require(len(matches)==1,"missing/duplicate exported PG pin")
    body=matches[0][1]
    require(re.search(r"\bUSE\s+"+sig+r"\s*;",body),"exported LEF power pin absent")
    require(not re.search(r"\b(?:POLYGON|PATH|VIA|ITERATE|MASK)\b",body),"unsupported exported PG geometry")
    layer=None;result=[]
    for event in re.finditer(r"\b(LAYER|RECT)\s+([^;]+);",body):
        value=event[2].split()
        if event[1]=="LAYER":
            require(len(value)==1 and value[0] in METALS,"unsupported exported power layer")
            layer=value[0]
        else:
            require(layer is not None and len(value)==4,"malformed exported PG rectangle")
            coords=[F(x)*1000 for x in value]
            require(all(x.denominator==1 for x in coords),"fractional-nm exported PG geometry")
            rr=list(map(int,coords));rectangle(rr);result.append((layer,rr))
    require(result,"empty exported PG geometry")
    return result

def parse_vias(def_text, tech_lef, dbu):
    """Pure DEF/LEF via geometry and placement derivation; reject unsupported forms."""
    scale=F(1000,dbu)
    def nm(x):
        z=F(x)*scale
        require(z.denominator==1,"via coordinate not representable at integer nm")
        return int(z)
    via_layers={**METALS,"Via1":35,"Via2":38,"Via3":40}
    definitions={}
    for m in re.finditer(r"(?m)^\s*VIA\s+(\S+)(?:\s+DEFAULT)?\s*\n(.*?)^\s*END\s+\1\s*$",tech_lef,re.S):
        name,body=m.group(1,2);geometry=defaultdict(list);layer=None;unsupported=False
        for part in re.split(r";",body):
            lm=re.search(r"\bLAYER\s+(\w+)",part)
            if lm:
                layer=lm[1]
                if layer not in via_layers: unsupported=True
            rm=re.search(r"\bRECT\s+(-?[\d.]+)\s+(-?[\d.]+)\s+(-?[\d.]+)\s+(-?[\d.]+)",part)
            if rm:
                require(layer is not None,"tech via RECT without layer")
                rr=[F(v)*1000 for v in rm.groups()]
                require(all(x.denominator==1 for x in rr),"fractional-nm technology via")
                if layer in via_layers: geometry[str(via_layers[layer])].append(rectangle(tuple(map(int,rr))))
        if geometry or unsupported: definitions[name]={"source":"technology_lef","layers":dict(geometry),"unsupported":unsupported}
    section=re.search(r"\bVIAS\s+\d+\s*;(.*?)END VIAS",def_text,re.S)
    if section:
        for name,body in re.findall(r"-\s+(\S+)\s+(.*?);",section[1],re.S):
            geometry=defaultdict(list)
            if "+ VIARULE" in body:
                def values(key,n,default=None):
                    mm=re.search(r"\+\s+"+key+r"\s+((?:-?[\d.]+\s*){"+str(n)+r"})",body)
                    require(mm is not None or default is not None,"missing generated via "+key)
                    return list(map(F,mm[1].split())) if mm else list(map(F,default))
                cut=values("CUTSIZE",2);space=values("CUTSPACING",2);enc=values("ENCLOSURE",4)
                rows,cols=values("ROWCOL",2,[1,1])
                require(rows.denominator==cols.denominator==1 and 0<rows<=10000 and 0<cols<=10000,
                        "invalid generated via array")
                rows,cols=int(rows),int(cols);origin=values("ORIGIN",2,[0,0]);off=values("OFFSET",4,[0,0,0,0])
                layers=re.search(r"\+\s+LAYERS\s+(\w+)\s+(\w+)\s+(\w+)",body)
                require(layers and all(x in via_layers for x in layers.groups()),"unknown generated via layers")
                low,mid,high=layers.groups()
                require((via_layers[low],via_layers[mid],via_layers[high]) in ((34,35,36),(36,38,42),(42,40,46)),
                        "invalid generated via stack")
                require(not re.search(r"\+\s+(?:PATTERN|MASK)",body),"unsupported generated via mask/pattern")
                width=cols*cut[0]+(cols-1)*space[0];height=rows*cut[1]+(rows-1)*space[1]
                x0=origin[0]-width/2;y0=origin[1]-height/2
                for row in range(rows):
                    for col in range(cols):
                        x=x0+col*(cut[0]+space[0]);y=y0+row*(cut[1]+space[1])
                        geometry[str(via_layers[mid])].append(rectangle(tuple(nm(z) for z in (x,y,x+cut[0],y+cut[1]))))
                for layer,ex,ey,ox,oy in ((low,*enc[:2],*off[:2]),(high,*enc[2:],*off[2:])):
                    geometry[str(via_layers[layer])].append(rectangle(tuple(nm(z) for z in
                        (x0-ex+ox,y0-ey+oy,x0+width+ex+ox,y0+height+ey+oy))))
            else:
                for layer,x0,y0,x1,y1 in re.findall(r"\+\s+RECT\s+(\w+)\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)",body):
                    require(layer in via_layers,"unsupported DEF via RECT layer")
                    geometry[str(via_layers[layer])].append(rectangle(tuple(nm(v) for v in (x0,y0,x1,y1))))
            require(geometry,"unparsed DEF via "+name)
            definitions[name]={"source":"final_def","layers":dict(geometry)}
    names=sorted(definitions,key=len,reverse=True);placements=[]
    if names:
        token=re.compile(r"\(\s*(\*|-?\d+)\s+(\*|-?\d+)(?:\s+-?\d+)?\s*\)|\b("+
                         "|".join(re.escape(x) for x in names)+r")\b(?:\s+(N|S|W|E|FN|FS|FW|FE)\b)?")
        matrices={"N":[1,0,0,1],"S":[-1,0,0,-1],"W":[0,-1,1,0],"E":[0,1,-1,0],
                  "FS":[1,0,0,-1],"FN":[-1,0,0,1],"FW":[0,1,1,0],"FE":[0,-1,-1,0]}
        for kind in ("SPECIALNETS","NETS"):
            sec=re.search(r"(?m)^"+kind+r"\s+\d+\s*;(.*?)END "+kind,def_text,re.S)
            if not sec:continue
            x=y=None
            for match in token.finditer(sec[1]):
                if match[1] is not None:
                    require(match[1]!="*" or x is not None,"unbound DEF wildcard")
                    require(match[2]!="*" or y is not None,"unbound DEF wildcard")
                    x=x if match[1]=="*" else nm(match[1]);y=y if match[2]=="*" else nm(match[2])
                else:
                    require(x is not None and y is not None,"via without routed coordinate")
                    definition=definitions[match[3]]
                    require(not definition.get("unsupported") and set(map(int,definition["layers"])) in ({34,35,36},{36,38,42},{42,40,46}),"unsupported instantiated via stack")
                    placements.append({"master":"VIA_"+match[3],
                        "transform":[*matrices[match[4] or "N"],x,y]})
    return definitions,placements

MAX_ARRAY_ELEMENTS = 1000000
MAX_EXPANDED_OCCURRENCES = 2000000
MAX_EXPANDED_SHAPES = 10000000
MAX_COORD_NM = 10**9


def certify_fill_difference(p, native_layout, native_top, final_layout, final_top,
                           expected_native_refs, trs, reg, polys):
    def require(value, message):
        if not value:
            raise ValueError("Fill subtree proof: "+message)

    require(native_top is not None and final_top is not None, "missing top cell")
    require(native_top.name == final_top.name, "top name changed")
    require(native_layout.dbu == final_layout.dbu == .001, "integer-nm DBU required")

    def transform(ct):
        require(ct.mag == 1.0 and ct.angle in (0.0,90.0,180.0,270.0),
                "magnified/non-orthogonal instance transform")
        x,y = ct.disp.x,ct.disp.y
        require(type(x) is int and type(y) is int and max(abs(x),abs(y)) <= MAX_COORD_NM,
                "noninteger/unbounded instance translation")
        simple = p.Trans(int(ct.angle/90),ct.is_mirror(),x,y)
        values = list(trs(simple))
        require(len(values) == 6 and all(type(v) is int for v in values),
                "transform serialization is not integer affine")
        a,b,c,d,x,y = values
        require(a*a+c*c == b*b+d*d == 1 and a*b+c*d == 0
                and a*d-b*c in (-1,1), "invalid unit orthogonal affine transform")
        return values

    def refs(cell):
        result = []
        for instance in cell.each_inst():
            cia = instance.cell_inst
            if instance.is_regular_array():
                count = int(instance.na)*int(instance.nb)
                require(0 < count <= MAX_ARRAY_ELEMENTS, "array expansion exceeds safe bound")
            else:
                count = 1
            expanded = 0
            for ct in cia.each_cplx_trans():
                result.append({"master":instance.cell.name, "transform":transform(ct)})
                expanded += 1
                require(expanded <= count, "native array expansion count mismatch")
            require(expanded == count, "native array expansion incomplete")
        require(len(result) <= MAX_EXPANDED_OCCURRENCES, "too many direct expanded references")
        return sorted(result,key=lambda row:(row["master"],tuple(row["transform"])))

    def ref_counter(records):
        require(isinstance(records,(list,tuple)), "reference records must be a sequence")
        values = []
        for row in records:
            require(isinstance(row,dict) and set(row) == {"master","transform"},
                    "unexpected native reference record schema")
            tr = row["transform"]
            require(isinstance(row["master"],str) and row["master"], "empty referenced master")
            require(isinstance(tr,(list,tuple)) and len(tr) == 6 and all(type(x) is int for x in tr),
                    "invalid expected reference transform")
            a,b,c,d,x,y = tr
            require(a*a+c*c == b*b+d*d == 1 and a*b+c*d == 0 and a*d-b*c in (-1,1)
                    and max(abs(x),abs(y)) <= MAX_COORD_NM,
                    "invalid expected reference affine transform")
            values.append((row["master"],tuple(tr)))
        return Counter(values)

    def direct_shapes(layout,cell):
        found = []
        for li in layout.layer_indexes():
            info = layout.get_info(li)
            for shape in cell.shapes(li).each():
                require(shape.is_box() or shape.is_polygon() or shape.is_simple_polygon()
                        or shape.is_path() or shape.is_text(),
                        "unsupported shape primitive in "+cell.name)
                found.append((int(info.layer),int(info.datatype),shape))
        return found

    def reachable(layout,top):
        color,child_refs,shapes,budgets = {},{},{},{}
        def visit(cell):
            name = cell.name
            require(color.get(name) != 1, "cyclic cell hierarchy at "+name)
            if color.get(name) == 2:
                return
            color[name] = 1
            try:
                child_refs[name] = refs(cell)
            except RuntimeError as exc:
                raise ValueError("Fill subtree proof: malformed/cyclic native hierarchy at "+name) from exc
            shapes[name] = direct_shapes(layout,cell)
            occurrences,total_shapes = 1,len(shapes[name])
            for row,count in ref_counter(child_refs[name]).items():
                child = layout.cell(row[0])
                require(child is not None, "missing referenced cell")
                visit(child)
                occurrences += count*budgets[child.name][0]
                total_shapes += count*budgets[child.name][1]
            require(occurrences <= MAX_EXPANDED_OCCURRENCES, "expanded hierarchy exceeds safe bound")
            require(total_shapes <= MAX_EXPANDED_SHAPES, "expanded shape count exceeds safe bound")
            budgets[name] = (occurrences,total_shapes)
            color[name] = 2
        visit(top)
        return child_refs,shapes,budgets

    nrefs,nshapes,nbudgets = reachable(native_layout,native_top)
    frefs,fshapes,fbudgets = reachable(final_layout,final_top)
    native_counter = ref_counter(nrefs[native_top.name])
    final_counter = ref_counter(frefs[final_top.name])
    require(native_counter == ref_counter(expected_native_refs),
            "native top reference multiset differs from source-bound expected inventory")
    require(not (native_counter-final_counter), "final removed or moved a native top reference")
    extra_counter = final_counter-native_counter
    extra = [{"master":name,"transform":list(tr),"count":count}
             for (name,tr),count in sorted(extra_counter.items())]
    extra_cells = set()
    def certify_cell(name):
        if name in extra_cells:
            return
        extra_cells.add(name)
        for layer,dt,shape in fshapes[name]:
            require(not shape.is_text(), "text hidden inside added fill subtree "+name)
            require((layer,dt) == (22,4), "non-dummy geometry hidden inside added fill subtree "+name)
            require(shape.is_box() or shape.is_polygon() or shape.is_simple_polygon(),
                    "unsupported dummy primitive in added fill subtree "+name)
            poly = p.Polygon(shape.box) if shape.is_box() else p.Polygon(shape.simple_polygon) if shape.is_simple_polygon() else shape.polygon
            require(poly.area() > 0, "zero-area dummy geometry")
        for row in frefs[name]:
            certify_cell(row["master"])
    for row in extra:
        certify_cell(row["master"])

    def direct_dummy(cell):
        ix = final_layout.find_layer(22,4)
        return p.Region(cell.shapes(ix)).merged() if ix is not None else p.Region()

    cells = []
    for name in sorted(extra_cells):
        cell = final_layout.cell(name)
        cells.append({"name":name,
                      "direct_dummy_polygons":polys(direct_dummy(cell)),
                      "recursive_dummy_polygons":polys(reg(final_layout,cell,22,4)),
                      "child_references":frefs[name]})

    def labels(layout,top):
        result = []
        for li in layout.layer_indexes():
            info = layout.get_info(li)
            iterator = top.begin_shapes_rec(li)
            while not iterator.at_end():
                shape = iterator.shape()
                if shape.is_text():
                    text = shape.text.transformed(iterator.trans())
                    result.append({"layer":int(info.layer),"datatype":int(info.datatype),
                                   "string":text.string,"transform":list(trs(text.trans)),
                                   "font":int(text.font),"size":int(text.size),
                                   "halign":int(text.halign),"valign":int(text.valign)})
                iterator.next()
        return sorted(result,key=lambda row:json.dumps(row,sort_keys=True,separators=(",",":")))

    native_labels,final_labels = labels(native_layout,native_top),labels(final_layout,final_top)
    require(native_labels == final_labels, "transformed labels changed")
    native_bbox,final_bbox = native_top.bbox(),final_top.bbox()
    nb = [native_bbox.left,native_bbox.bottom,native_bbox.right,native_bbox.top]
    fb = [final_bbox.left,final_bbox.bottom,final_bbox.right,final_bbox.top]
    require(nb == fb, "top bounding box changed")
    keys = sorted({(int(info.layer),int(info.datatype))
                   for layout in (native_layout,final_layout) for info in layout.layer_infos()})
    checks = []
    for layer,dt in keys:
        before = reg(native_layout,native_top,layer,dt)
        after = reg(final_layout,final_top,layer,dt)
        added,removed = after-before,before-after
        if (layer,dt) == (22,4):
            require(removed.is_empty(), "dummy COMP removal")
        else:
            require((before^after).is_empty(), "non-dummy layer geometry changed "+str((layer,dt)))
        checks.append({"layer":layer,"datatype":dt,"native_area_nm2":int(before.area()),
                       "final_area_nm2":int(after.area()),"added_area_nm2":int(added.area()),
                       "removed_area_nm2":int(removed.area()),
                       "removed_empty":bool(removed.is_empty()),
                       "geometry_equal":bool((before^after).is_empty()),
                       "additive_only_allowed":(layer,dt)==(22,4)})
    return {"extra_references":extra,"cells":cells,
            "layer_checks":{"geometry":checks,"transformed_labels":native_labels,
                            "labels_unchanged":True,"top_bbox_nm":nb,"top_bbox_unchanged":True,
                            "native_reference_count":sum(native_counter.values()),
                            "final_reference_count":sum(final_counter.values()),
                            "expanded_native_occurrences":nbudgets[native_top.name][0],
                            "expanded_final_occurrences":fbudgets[final_top.name][0],
                            "extra_subtree_cell_count":len(cells),
                            "array_expansion_policy":"Explicit bounded each_cplx_trans expansion; unit orthogonal integer-nm transforms only."}}


def resolve(path):
    p=Path(path)
    if not p.is_absolute(): p=ROOT/p
    if str(p).startswith("/work/") and ROOT!=Path("/work"): p=ROOT/str(p)[6:]
    return p.resolve()
def checked_bindings(request):
    result={}
    for key,entry in request["bindings"].items():
        require(set(entry)=={"path","sha256"} and re.fullmatch(r"[0-9a-f]{64}",entry["sha256"]),
                "bad binding "+key)
        path=resolve(entry["path"]);require(path.is_file() and sha(path)==entry["sha256"],"stale binding "+key)
        result[key]=path
    needed={"final_gds","source_native_gds","final_odb","final_def","final_readback",
            "region_audit","exported_lef","library_gds","library_lef","technology_lef","design_contract","prelaunch"}
    require(needed|set(PINNED_PDK_SHA)<=set(result),"incomplete native source/rule bindings")
    require(all(sha(result[k])==h for k,h in PINNED_PDK_SHA.items()),"pinned PDK/library rule bytes differ")
    require(request.get("helper_sha256")==sha(__file__) and request.get("interval_sha256")==sha(bi.__file__),
            "helper source hash differs")
    return result

# Only this function requires the pinned native KLayout Python.
def build_geometry(request):
    import klayout.db as p
    require(request.get("schema_version")==SCHEMA and request.get("purpose") in
            ("final_candidate","diagnostic","fixture"),"unknown request")
    sources=checked_bindings(request);before={k:sha(v) for k,v in sources.items()}
    native=load(sources["final_readback"]);snapshot=native["design_snapshot"]
    require(native["input_odb"]["sha256"]==before["final_odb"],"readback ODB detached")
    audit=load(sources["region_audit"])
    require(audit["input_odb"]["sha256"]==before["final_odb"],"region audit ODB detached")
    contract=load(sources["design_contract"])
    require(request["top"]==contract["top"],"top differs from contract")
    final=request["purpose"]=="final_candidate"
    if final:
        require(native.get("readout_mode")=="persistence","final snapshot must be native persistence readback")
        require(audit.get("passed") is True and audit.get("violations")==[],"final native region audit incomplete")
        require({"export_report","fill_report","final_lvs","final_precheck"}<=set(sources),"no final export/fill/signoff chain")
        for key in ("final_lvs","final_precheck"):
            report=load(sources[key])
            require(report.get("passed") is True and report.get("gds_sha256")==before["final_gds"],
                    "final filled "+key+" missing/stale")
        pre=load(sources["final_precheck"])
        require(pre.get("tests")==12 and all(pre.get(k)==0 for k in ("failures","errors","skipped","returncode")),
                "incomplete final precheck")
        ex=load(sources["export_report"])
        require(ex.get("source_gds_sha256")==before["source_native_gds"]
                and ex.get("lef_sha256")==before["exported_lef"]
                and ex.get("design_contract_sha256")==before["design_contract"],"detached native export")
    layouts=[]
    for key in ("final_gds","library_gds","source_native_gds"):
        ly=p.Layout();ly.read(str(sources[key]));require(abs(ly.dbu-.001)<1e-12,"GDS must use integer nm DBU")
        layouts.append(ly)
    ly,lib,native_ly=layouts;top=ly.cell(request["top"]);require(top is not None,"top missing from final GDS")
    def reg(layout,cell,num,dt=0):
        ix=layout.find_layer(num,dt)
        rr=p.Region(cell.begin_shapes_rec(ix)) if ix is not None else p.Region()
        rr.min_coherence=True
        return rr.merged()
    def poly(v):
        return {"hull_nm":[[x.x,x.y] for x in v.each_point_hull()],
                "holes_nm":[[[x.x,x.y] for x in v.each_point_hole(h)] for h in range(v.holes())]}
    def polys(rr): return sorted((poly(v) for v in rr.each()),key=lambda x:canonical(x))
    def trs(t):
        o=t.trans(p.Point(0,0));x=t.trans(p.Point(1,0));y=t.trans(p.Point(0,1))
        return [x.x-o.x,y.x-o.x,x.y-o.y,y.y-o.y,o.x,o.y]
    orientations={"R0":0,"R90":1,"R180":2,"R270":3,"MX":4,"MY":6,"MXR90":5,"MYR90":7}
    scale=F(1000,snapshot["dbu_per_um"])
    def nm(v):
        z=v*scale;require(z.denominator==1,"non-integer-nm native coordinate");return int(z)
    def itr(row):
        require(row["orientation"] in orientations,"unsupported native orientation")
        x,y=map(nm,row["origin"])
        return trs(p.Trans(orientations[row["orientation"]]%4,orientations[row["orientation"]]>=4,x,y))
    de=sources["final_def"].read_text()
    via_definitions,via_placements=parse_vias(de,sources["technology_lef"].read_text(),snapshot["dbu_per_um"])
    refs=[]
    for instance in top.each_inst():
        require(not instance.is_regular_array(),"array references unsupported: explicit inventory required")
        refs.append({"master":instance.cell.name,"transform":trs(instance.trans)})
    native_instances=snapshot["instances"]
    require(len({r["name"] for r in native_instances})==len(native_instances),"duplicate native instance")
    expected_refs=[{"master":r["master"],"transform":itr(r)} for r in native_instances]
    source_top=native_ly.cell(request["top"])
    fill_certification=certify_fill_difference(p,native_ly,source_top,ly,top,
        expected_refs+via_placements,trs,reg,polys)
    fill_refs=[{"master":row["master"],"transform":row["transform"]}
               for row in fill_certification["extra_references"] for _ in range(row["count"])]
    source_refs=expected_refs+via_placements
    # DEF components must describe the same native names/master multiset.
    de=sources["final_def"].read_text()
    sec=re.search(r"COMPONENTS\s+(\d+)\s*;(.*?)END COMPONENTS",de,re.S)
    require(sec is not None,"DEF component inventory missing")
    cm=re.findall(r"^\s*-\s+(\S+)\s+(\S+)",sec[2],re.M)
    require(len(cm)==int(sec[1])==len(native_instances) and Counter(cm)==
            Counter((x["name"],x["master"]) for x in native_instances),"DEF/native component inventory differs")
    lef=sources["library_lef"].read_text();masters={};instances=[];excluded=[];targets=[]
    digital_layers={k:p.Region() for k in FEOL}
    macro=contract["macro"]
    for row in native_instances:
        tr=itr(row);name=row["master"]
        if name==macro["cell"] and row["name"]==macro["instance_name"]:
            require(row["fixed"],"analog macro not fixed")
            excluded.append({"name":row["name"],"master":name,"transform":tr,"native_record":row});continue
        require(name.startswith("gf180mcu_fd_sc_mcu7t5v0__"),"unknown digital/analog master "+name)
        cell=ly.cell(name);original=lib.cell(name)
        require(cell is not None and original is not None,"missing pinned library master "+name)
        if name not in masters:
            keys=sorted({(x.layer,x.datatype) for x in ly.layer_infos()+lib.layer_infos()})
            geometry={}
            for key in keys:
                a=reg(ly,cell,*key);b=reg(lib,original,*key)
                require((a^b).is_empty(),"modified pinned library cell "+name+" "+str(key))
                if not a.is_empty(): geometry[str(key)]=polys(a)
            m=re.search(r"\bMACRO\s+"+re.escape(name)+r"\s(.*?)\bEND\s+"+re.escape(name)+r"\b",lef,re.S)
            require(m is not None,"master missing from pinned LEF")
            size=re.search(r"\bSIZE\s+([\d.]+)\s+BY\s+([\d.]+)\s*;",m[1])
            require(size is not None,"master size absent")
            szq=[F(v)*1000 for v in size.groups()]
            require(all(v.denominator==1 for v in szq),"fractional-nm LEF cell size")
            sz=list(map(int,szq))
            loc={k:reg(lib,original,*k) for k in FEOL}
            require(loc[12,0].is_empty() and loc[23,5].is_empty(),"unsupported digital body domain")
            aw=((loc[12,0]-loc[204,0])|loc[21,0]).merged()
            nc=loc[22,0]&loc[32,0];pc=loc[22,0]&loc[31,0]
            pa=(pc&aw).merged();na=(nc-aw).merged()
            require((pa-pa.overlapping(loc[55,0])).is_empty() and
                    (na-na.overlapping(loc[55,0])).is_empty(),"unclassified non-MV digital active")
            require((loc[22,0]-(loc[32,0]|loc[31,0])).is_empty(),"unclassified digital COMP")
            mt=[{"kind":kind,"polygon":pp} for kind,rr in (("PCOMP",pa),("NCOMP",na)) for pp in polys(rr)]
            masters[name]={"geometry_sha256":digest(geometry),"library_geometry_sha256":digest(geometry),
                           "lef_size_nm":sz,"targets":mt,"feol_layers":{str(k):polys(v) for k,v in loc.items()}}
        pins=[x for x in row["pins"] if x[0] in PG]
        entry={"name":row["name"],"master":name,"transform":tr,"physical_only":bool(row["physical_only"]),"master_type":row["master_type"],
               "pg_pins":pins,"bbox_nm":[nm(v) for v in row["bbox"]],"native_record":row}
        instances.append(entry)
        for j,t in enumerate(masters[name]["targets"]):
            targets.append({"id":row["name"]+"/"+str(j),"instance":row["name"],
                            "kind":t["kind"],"polygon":transform(t["polygon"],tr)})
        for key in FEOL:
            for po in masters[name]["feol_layers"][str(key)]:
                rr=transform(po,tr)
                qp=p.Polygon([p.Point(*v) for v in rr["hull_nm"]])
                for hole in rr["holes_nm"]: qp.insert_hole([p.Point(*v) for v in hole])
                digital_layers[key].insert(qp)
    require(len(excluded)==1,"contracted analog PHY exclusion differs")
    # No hidden top-level FEOL edits or extra instance domains.
    analog_cell=ly.cell(macro["cell"]);analog_tr=next(x for x in top.each_inst() if x.cell.name==macro["cell"]).trans
    for key in FEOL:
        actual=reg(ly,top,*key)
        analog=reg(ly,analog_cell,*key).transformed(analog_tr)
        expected=digital_layers[key]|analog
        require((actual^expected).is_empty(),"unclassified/modified top FEOL "+str(key))
    aux_masters={}
    for name in {r["master"] for r in via_placements}:
        cell=ly.cell(name);require(cell is not None,"missing generated GDS via")
        wanted=via_definitions[name.removeprefix("VIA_")]["layers"]
        actual={}
        for layer in ly.layer_infos():
            rr=reg(ly,cell,layer.layer,layer.datatype)
            if rr.is_empty():continue
            require(layer.datatype==0 and str(layer.layer) in wanted,"unexpected via FEOL/layer")
            expected=p.Region()
            for po in wanted[str(layer.layer)]: expected.insert(p.Polygon([p.Point(*v) for v in po["hull_nm"]]))
            require((rr^expected).is_empty(),"DEF/technology via geometry differs")
            actual[str(layer.layer)]=polys(rr)
        require(set(actual)==set(wanted),"missing via geometry layer")
        aux_masters[name]={"definition":via_definitions[name.removeprefix("VIA_")],"actual_layers":actual}
    for layer,dt in [(75,0),*[(110,x) for x in range(11,17)]]:
        require(reg(ly,top,layer,dt).is_empty(),"UNPROVEN metal-resistor/MIM conduction marker")
    allnw=reg(ly,top,21);dnw=reg(ly,top,12);lp=reg(ly,top,204);iso=reg(ly,top,23,5)
    require(dnw.is_empty() and iso.is_empty(),"UNPROVEN unsupported whole-layout DNWELL/ISOSUB")
    c=reg(ly,top,22);np=reg(ly,top,32);pp=reg(ly,top,31);res=reg(ly,top,110,5)
    nc=c&np;pc=c&pp
    taps=[{"id":kind+":"+str(i),"kind":kind,"polygon":po}
          for kind,rr in (("NTAP",(nc&allnw)-res),("PTAP",(pc-allnw)-res))
          for i,po in enumerate(polys(rr.merged()))]
    # Native BTerms + actual DEF PORT geometry establish seeds. LEF supplies only
    # physically exported PG rectangles contained in those same native pin boxes.
    ports={x[0]:x for x in snapshot["ports"]}
    def_section=re.search(r"PINS\s+\d+\s*;(.*?)END PINS",de,re.S)
    require(def_section is not None,"DEF pins absent")
    exported=sources["exported_lef"].read_text();seeds=[]
    units=re.search(r"UNITS DISTANCE MICRONS\s+(\d+)\s*;",de)
    require(units and int(units[1])==snapshot["dbu_per_um"],"DEF units differ")
    for rail,sig in (("VDPWR","POWER"),("VGND","GROUND")):
        require(rail in ports and ports[rail][2]==sig and ports[rail][3]==rail,"native PG BTerm differs")
        native_boxes=[]
        for status,boxes in ports[rail][4]:
            require(status in ("PLACED","FIRM","LOCKED","COVER"),"unplaced native PG pin")
            native_boxes.extend((k,[nm(v) for v in b]) for k,*b in boxes)
        dm=re.search(r"-\s+"+rail+r"\s.*?;",def_section[1],re.S)
        require(dm and re.search(r"\+\s+NET\s+"+rail+r"\b",dm[0]) and re.search(r"\+\s+USE\s+"+sig+r"\b",dm[0]),"DEF power net mismatch")
        def_boxes=[]
        for port in re.split(r"\+\s+PORT\b",dm[0])[1:]:
            place=re.search(r"\+\s+(?:FIXED|PLACED|COVER)\s*\(\s*(-?\d+)\s+(-?\d+)\s*\)\s+(N|S|E|W|FN|FS|FE|FW)",port)
            require(place,"DEF PG placement absent")
            dmap={"N":0,"W":1,"S":2,"E":3,"FS":4,"FW":5,"FN":6,"FE":7}
            tt=p.Trans(dmap[place[3]]%4,dmap[place[3]]>=4,int(place[1]),int(place[2]))
            for layer,x0,y0,x1,y1 in re.findall(r"\+\s+LAYER\s+(\w+)\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)",port):
                bb=p.Box(int(x0),int(y0),int(x1),int(y1)).transformed(tt)
                def_boxes.append((layer,[nm(v) for v in (bb.left,bb.bottom,bb.right,bb.top)]))
        require(Counter((k,tuple(b)) for k,b in def_boxes)==Counter((k,tuple(b)) for k,b in native_boxes),"DEF/native BTerm geometry differs")
        for layer,rr in parse_exported_pg_rectangles(exported,rail,sig):
            matches=[b for k,b in native_boxes if k==layer and contains_polygon(rectangle(b),rectangle(rr))]
            require(matches,"exported LEF pin detached from native BTerm")
            # Exported pin-label polygon plus drawing must actually exist.
            require((p.Region(p.Box(*rr))-reg(ly,top,METALS[layer],10)).is_empty(),
                    "exported PG pin missing GDS pin geometry")
            seeds.append({"rail":rail,"layer":METALS[layer],"polygon":rectangle(rr),
                          "native_pin_polygon":rectangle(matches[0])})
    domains={"nwell":polys(allnw),"dnwell":polys(dnw),"isosub":polys(iso),"lvpwell":polys(lp)}
    electrical={"layers":{str(k):polys(reg(ly,top,k)) for k in (34,35,36,38,42,40,46)},
                "contacts":polys(reg(ly,top,33)),"poly2":polys(reg(ly,top,30)),"seeds":seeds}
    require(before=={k:sha(v) for k,v in sources.items()},"source changed during native extraction")
    return {"schema_version":SCHEMA,"mode_id":MODE_ID,"scope":SCOPE,"purpose":request["purpose"],
            "top":request["top"],"sources":request["bindings"],
            "source_eligibility":{"final_artifacts_bound":final,
                "helper_sha256":sha(__file__),"interval_sha256":sha(bi.__file__)},
            "inventory":{"masters":masters,"instances":instances,"gds_references":refs,"excluded_analog":excluded,"auxiliary_routing_references":via_placements,"auxiliary_routing_masters":aux_masters,"source_gds_references":source_refs,"fill_references":fill_refs,"fill_certification":fill_certification},
            "domains":domains,"electrical":electrical,"targets":targets,"taps":taps}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--request",type=Path,required=True);ap.add_argument("--out-dir",type=Path,required=True)
    args=ap.parse_args();require(not (args.out_dir/"geometry.json").exists() and not (args.out_dir/"coverage.json").exists(),"output evidence already exists")
    request=load(args.request);geometry=build_geometry(request)
    args.out_dir.mkdir(parents=True,exist_ok=True)
    save(args.out_dir/"geometry.json",geometry)
    print("Native geometry extraction complete; starting exact host replay",flush=True)
    coverage=replay_geometry(geometry)
    save(args.out_dir/"coverage.json",coverage)
    print(json.dumps({k:coverage[k] for k in ("status","production_eligible","inventory_counts","edge_counts")}),flush=True)
    print(json.dumps({"mode_id":MODE_ID,"status":coverage["status"],
                      "production_eligible":coverage["production_eligible"],
                      "geometry_sha256":sha(args.out_dir/"geometry.json"),
                      "coverage_sha256":sha(args.out_dir/"coverage.json")}),flush=True)
if __name__=="__main__": main()
