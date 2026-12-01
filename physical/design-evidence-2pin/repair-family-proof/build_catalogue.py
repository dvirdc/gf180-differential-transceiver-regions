#!/usr/bin/env python3
"""Derive conservative resize families from all pinned GF180 Liberty semantics.

No resize is accepted by master naming alone. Pins, Boolean/three-state functions,
power pin semantics, conditional arc senses, and sequential semantics are parsed.
Electrical strengths, delay tables, capacitances, and power tables are deliberately
not logical equivalence: downstream native repair and timing checks remain required.
"""
from pathlib import Path
import argparse,hashlib,json,re,collections,copy

QUOTED=r'"(?:\\[\s\S]|[^"\\])*"'

def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def digest(obj):return hashlib.sha256(json.dumps(obj,sort_keys=True,separators=(',',':')).encode()).hexdigest()
def norm(s):
    s=re.sub(r'\\\s*\n','',s.strip())
    if s.startswith('"') and s.endswith('"'):s=s[1:-1]
    return re.sub(r'\s+',' ',s).strip()
def matching(text,start,left,right):
    depth=0
    for m in re.finditer(QUOTED+'|['+re.escape(left+right)+']',text[start:]):
        tok=m.group()
        if tok==left:depth+=1
        elif tok==right:
            depth-=1
            if depth==0:return start+m.start()
    raise ValueError('Unbalanced Liberty group')
def entries(text):
    pos=0;attrs={};groups=[]
    while pos<len(text):
        m=re.match(r'\s*([A-Za-z_]\w*)\s*([:(])',text[pos:])
        if not m:
            if text[pos:].strip():raise ValueError('Unsupported Liberty statement '+text[pos:pos+100])
            break
        name,kind=m.groups();pos+=m.end()
        if kind==':':
            end=next(x for x in re.finditer(QUOTED+'|;',text[pos:]) if x.group()==';')
            value=norm(text[pos:pos+end.start()]);pos+=end.end()
            if name in attrs:raise ValueError('Duplicate Liberty attribute '+name)
            attrs[name]=value
        else:
            end=matching(text,pos-1,'(',')');args=norm(text[pos:end]);pos=end+1
            while pos<len(text) and text[pos].isspace():pos+=1
            if text[pos]==';':
                if name in attrs:raise ValueError('Duplicate complex attribute '+name)
                attrs[name]={'args':args};pos+=1
            elif text[pos]=='{':
                end=matching(text,pos,'{','}');groups.append((name,args,text[pos+1:end]));pos=end+1
            else:raise ValueError('Unknown Liberty group suffix')
    return attrs,groups

CELL_NUMERIC={'area','cell_leakage_power','drive_strength'}
PIN_ELECTRICAL={'capacitance','rise_capacitance','fall_capacitance','max_capacitance','min_capacitance',
                'max_transition','min_transition','max_fanout','fanout_load','min_period','min_pulse_width_high','min_pulse_width_low'}
TIMING_NUMERIC={'intrinsic_rise','intrinsic_fall','rise_resistance','fall_resistance','rise_pin_resistance','fall_pin_resistance','slope_rise','slope_fall'}

def structural_group(group):
    name,args,body=group;attrs,groups=entries(body)
    return {'group':name,'args':args,'attributes':attrs,'groups':[structural_group(g) for g in groups]}

def cell_semantics(body):
    attrs,groups=entries(body);result={'cell_attributes':{k:v for k,v in attrs.items() if k not in CELL_NUMERIC},'pins':{},'pg_pins':{},'sequential':[],'other_groups':[]}
    for kind,name,body in groups:
        if kind=='leakage_power':continue
        if kind=='pg_pin':
            result['pg_pins'][name]=structural_group((kind,name,body));continue
        if kind=='pin':
            pa,pg=entries(body);pin={'attributes':{k:v for k,v in pa.items() if k not in PIN_ELECTRICAL},'timing_arcs':[],'other_groups':[]}
            for sub in pg:
                if sub[0]=='internal_power':continue
                if sub[0]=='timing':
                    ta,tg=entries(sub[2]);arc={k:v for k,v in ta.items() if k not in TIMING_NUMERIC}
                    allowed_tables={'cell_rise','cell_fall','rise_transition','fall_transition','rise_constraint','fall_constraint','retaining_rise','retaining_fall','retain_rise_slew','retain_fall_slew'}
                    unknown=[g[0] for g in tg if g[0] not in allowed_tables]
                    if unknown:raise ValueError('Unknown timing table '+str(unknown))
                    pin['timing_arcs'].append(arc)
                else:pin['other_groups'].append(structural_group(sub))
            pin['timing_arcs']=sorted(pin['timing_arcs'],key=lambda x:json.dumps(x,sort_keys=True));result['pins'][name]=pin
        elif kind in {'ff','latch','statetable','ff_bank','latch_bank','test_cell','memory'}:
            result['sequential'].append(structural_group((kind,name,body)))
        else:result['other_groups'].append(structural_group((kind,name,body)))
    result['sequential']=sorted(result['sequential'],key=lambda x:json.dumps(x,sort_keys=True))
    return result

def read_library(path):
    text=Path(path).read_text();text=re.sub(r'/\*.*?\*/|//[^\n]*','',text,flags=re.S)
    cells={};pos=0
    while True:
        m=re.search(r'\bcell\s*\(\s*([\w]+)\s*\)\s*\{',text[pos:])
        if not m:break
        name=m[1];begin=pos+m.end()-1;end=matching(text,begin,'{','}')
        if name in cells:raise ValueError('Duplicate master '+name)
        cells[name]=cell_semantics(text[begin+1:end]);pos=end+1
    if not cells:raise ValueError('No cells parsed')
    return cells

def write_catalogue(libraries,out):
    out.mkdir(parents=True,exist_ok=True);per=[]
    for path in libraries:
        print('Parsing',path.name,flush=True);per.append(read_library(path))
    names=set(per[0]);assert all(set(p)==names for p in per),'Different master inventory between PVT libraries'
    masters={};families=collections.defaultdict(list)
    for name in sorted(names):
        semantics=per[0][name]
        core=copy.deepcopy(semantics)
        for pin in core['pins'].values():pin.pop('timing_arcs')
        for corner in per:
            other=copy.deepcopy(corner[name])
            for pin in other['pins'].values():pin.pop('timing_arcs')
            assert other==core, 'Pin/function/three-state/power/sequence semantics differ across PVT: '+name
        per_corner_semantics={libraries[i].stem:p[name] for i,p in enumerate(per)}
        seq=bool(semantics['sequential']) or 'clock_gating_integrated_cell' in semantics['cell_attributes']
        seq=seq or any(any(k.startswith('clock_gate_') or k=='clock' for k in p['attributes']) for p in semantics['pins'].values())
        # Unrecognized behavioral structures are exact-only, never broad families.
        exact=seq or bool(semantics['other_groups']) or any(p['other_groups'] for p in semantics['pins'].values())
        drive_base=re.sub(r'_\d+$','',name)
        fid=('exact:'+name) if exact else 'logic:'+drive_base+':'+digest(per_corner_semantics)
        pins=semantics['pins'];inputs=[p for p,v in pins.items() if v['attributes'].get('direction')=='input'];outputs=[p for p,v in pins.items() if v['attributes'].get('direction')=='output']
        all_io=len(inputs)+len(outputs)==len(pins)
        positive=not exact and all_io and len(inputs)==1 and len(outputs)==1 and inputs[0]=='I' and pins[outputs[0]]['attributes'].get('function')=='I' and 'three_state' not in pins[outputs[0]]['attributes']
        constant=None
        if not exact and all_io and not inputs and len(outputs)==1 and 'three_state' not in pins[outputs[0]]['attributes']:
            function=pins[outputs[0]]['attributes'].get('function');constant=int(function) if function in ('0','1') else None
        masters[name]={'family_id':fid,'exact_master_only':exact,'positive_buffer':positive,
                       'input_pin':inputs[0] if positive else None,'output_pin':outputs[0] if positive or constant is not None else None,
                       'constant':constant,'semantics_sha256':digest(per_corner_semantics),'semantics':semantics,'semantics_by_pvt':per_corner_semantics,
                       'proof':{'all_three_pvt_logical_core_equal':True,'resize_signature_compares_each_corresponding_pvt':True,'pin_names_and_directions_equal':True,
                                'boolean_and_three_state_functions_equal':True,'conditional_arc_senses_equal':True,
                                'pg_pin_signature_equal':True,'sequential_master_changes_forbidden':True}}
        families[fid].append(name)
    # Independent invariant checks prevent family IDs or convenience flags drifting.
    for fid,members in families.items():
        assert all(masters[m]['semantics_by_pvt']==masters[members[0]]['semantics_by_pvt'] for m in members)
        if any(masters[m]['exact_master_only'] for m in members):assert len(members)==1
    for name,m in masters.items():
        if m['positive_buffer']:
            assert not m['exact_master_only'] and m['semantics']['pins'][m['output_pin']]['attributes']['function']=='I'
            assert 'three_state' not in m['semantics']['pins'][m['output_pin']]['attributes']
    obj={'schema_version':1,'scope':'Conservative combinational resize equivalence and positive-buffer/tie origin recognition; all electrical repair, STA and physical checks remain mandatory.',
         'libraries':[{'path':str(p.resolve()),'runtime_path':'/pdk/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/lib/'+p.name,'sha256':sha(p)} for p in libraries],
         'parser_sha256':sha(__file__),'masters':masters,'families':dict(sorted(families.items()))}
    (out/'catalogue.json').write_text(json.dumps(obj,indent=2,sort_keys=True)+'\n')
    lines=['# Generated from complete pinned Liberty logical semantics. Do not edit.','array set ::functional_repair_family {}','array set ::functional_repair_buffer_input {}','array set ::functional_repair_constant {}']
    for name,m in masters.items():
        lines.append('set ::functional_repair_family('+name+') {'+m['family_id']+'}')
        if m['positive_buffer']:lines.append('set ::functional_repair_buffer_input('+name+') {'+m['input_pin']+'}')
        if m['constant'] is not None:lines.append('set ::functional_repair_constant('+name+') '+str(m['constant']))
    (out/'catalogue.tcl').write_text('\n'.join(lines)+'\n')
    summary={'masters':len(masters),'families':len(families),'resizable_families':sum(len(v)>1 for v in families.values()),'positive_buffers':[n for n,m in masters.items() if m['positive_buffer']],
             'constant_cells':{n:m['constant'] for n,m in masters.items() if m['constant'] is not None},'exact_only_cells':[n for n,m in masters.items() if m['exact_master_only']],
             'all_pvt_logical_core_semantics_match':True,'pvt_timing_arc_differences_retained':[n for n in sorted(names) if any(p[n]!=per[0][n] for p in per)],'inputs_sha256':{str(p.resolve()):sha(p) for p in libraries},
             'catalogue_sha256':sha(out/'catalogue.json'),'tcl_sha256':sha(out/'catalogue.tcl'),'parser_sha256':sha(__file__)}
    (out/'verification.json').write_text(json.dumps(summary,indent=2,sort_keys=True)+'\n');print(json.dumps(summary,indent=2))

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--liberty-dir',type=Path,required=True);p.add_argument('--out',type=Path,required=True);a=p.parse_args()
    libs=[a.liberty_dir/('gf180mcu_fd_sc_mcu7t5v0__'+corner+'.lib') for corner in ('tt_025C_3v30','ss_125C_3v00','ff_n40C_3v60')]
    write_catalogue(libs,a.out)
