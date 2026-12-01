"""Strict shared inventory and evidence helpers for the two-pin clock audit."""
from pathlib import Path
from collections import Counter
import hashlib
import json
import re

ROOT = Path(__file__).resolve().parents[2]
CORNERS = frozenset(f'{rc}_{pvt}' for rc in ('min','nom','max')
                    for pvt in ('tt_025C_3v30','ss_125C_3v00','ff_n40C_3v60'))
PREFIX = 'gf180mcu_fd_sc_mcu7t5v0__'

def require(condition, message):
    if not condition:
        raise ValueError(message)

def sha(path): return hashlib.sha256(Path(path).read_bytes()).hexdigest()
def load(path): return json.loads(Path(path).read_text())
def save(path, value): Path(path).write_text(json.dumps(value,indent=2,sort_keys=True)+'\n')
def ident(value):
    value=value.strip()
    return value[1:] if value.startswith('\\') else value

def parse_native_netlist(path, top, macro):
    text=re.sub(r'/\*.*?\*/|//[^\n]*','',Path(path).read_text(),flags=re.S)
    require(re.findall(r'^\s*module\s+(\S+)\s*\(',text,re.M)==[top], 'Expected exact single top module')
    cell_pattern=re.compile(r'^\s*('+re.escape(PREFIX)+r'\w+|'+re.escape(macro)+r')\s+(\\\S+|[\w$./]+)\s*\((.*?)\);',re.M|re.S)
    cells={}
    for typ,name,body in cell_pattern.findall(text):
        name=ident(name); require(name not in cells,'Duplicate native instance '+name)
        pins={}
        for pin,expr in re.findall(r'\.(\w+)\s*\(([^()]*)\)',body):
            expr=ident(expr)
            require(pin not in pins and expr and not any(x in expr for x in '{},()'), 'Unsupported pin expression at '+name)
            pins[pin]=expr
        residue=re.sub(r'\.\w+\s*\([^()]*\)','',body).replace(',','').strip()
        require(not residue and (pins or re.fullmatch(re.escape(PREFIX)+r'(?:endcap|filltie|fill_\d+|fillcap_\d+)',typ)),'Malformed native cell '+name)
        cells[name]={'type':typ,'pins':pins}
    require(cells,'No native cells parsed')
    # Fail closed on any unparsed instance or behavioral construct.
    residue=cell_pattern.sub('',text)
    residue=re.sub(r'^\s*module\s+\S+\s*\([^;]*\)\s*;','',residue,flags=re.M|re.S)
    residue=re.sub(r'^\s*(?:input|output|inout|wire|assign)\s+[^;]*;','',residue,flags=re.M)
    residue=re.sub(r'\bendmodule\b','',residue)
    require(not residue.strip(),'Unsupported/unparsed netlist structure: '+residue.strip()[:120])
    # Scalar aliases are allowed in final OpenROAD netlists. Expressions are not.
    aliases={}
    for lhs,rhs in re.findall(r'^\s*assign\s+(.+?)\s*=\s*(.+?)\s*;',text,re.M):
        lhs,rhs=ident(lhs),ident(rhs)
        require(lhs not in aliases and not any(x in lhs+rhs for x in '{}(),&|~^?+*'), 'Unsupported or duplicate net alias')
        aliases[lhs]=rhs
    def canonical(net):
        seen=set()
        while net in aliases:
            require(net not in seen,'Cyclic net alias '+net);seen.add(net);net=aliases[net]
        return net
    for cell in cells.values():
        cell['pins']={pin:canonical(net) for pin,net in cell['pins'].items()}
    return cells,canonical

def clock_inventory(netlist, contract, ownership, catalogue=None):
    cells,canonical=parse_native_netlist(netlist,contract['top'],contract['macro']['cell'])
    expected=contract['expected_mapping']; mapped=ownership['clock_inventory']
    require(ownership['design_contract']==contract['_binding'],'Ownership belongs to a different design contract')
    ff={n:c for n,c in cells.items() if re.fullmatch(re.escape(PREFIX)+r'dff\w+_\d+',c['type'])}
    gates={n:c for n,c in cells.items() if re.fullmatch(re.escape(PREFIX)+r'icgtp_\d+',c['type'])}
    require(len(ff)==expected['flip_flops'] and len(gates)==expected['total_clock_gates'],'Final native FF/ICG counts differ from contract')
    require(set(gates)==set(mapped['gates']),'Final ICG instance set differs from mapped ownership')
    mapped_ff={c['instance']:c for g in mapped['gates'].values() for c in g['consumers']}
    expected_ff=set(mapped_ff)
    require(set(ff)==expected_ff,'Final FF instance set differs from mapped ownership')
    for name,cell in ff.items():
        require(re.sub(r'_\d+$','',cell['type'])==re.sub(r'_\d+$','',mapped_ff[name]['type']),'FF function/reset family changed: '+name)
    state={canonical(q):r for q,r in contract['state_regions'].items()}
    actual_q=[c['pins'].get('Q') for c in ff.values()]
    require(None not in actual_q and len(set(actual_q))==len(actual_q) and set(actual_q)==set(state),'Final state Q-net inventory differs from contract')
    drivers={}
    # Only actual native clock buffers/inverters, ICGs and ties may drive clocks/constants.
    for name,c in cells.items():
        short=c['type'].removeprefix(PREFIX)
        if re.fullmatch(r'(?:clkbuf|buf|clkinv|inv)_\d+',short): port='Z' if 'buf' in short else 'ZN'
        elif re.fullmatch(r'icgtp_\d+',short): port='Q'
        elif re.fullmatch(r'tieh(?:_\d+)?',short): port='Z'
        elif re.fullmatch(r'tiel(?:_\d+)?',short): port='ZN'
        else: continue
        # CTS dummy loads legitimately omit their unconnected output.
        if port not in c['pins']: continue
        net=c['pins'][port];require(net not in drivers,'Duplicate clock/constant driver '+net)
        drivers[net]=(name,c,short)
    def native_constant(net):
        entry=drivers.get(net)
        if entry and re.fullmatch(r'tie[hl](?:_\d+)?',entry[2]):
            return (1 if entry[2].startswith('tieh') else 0,entry[0])
        return (None,None)
    def trace(net, stop_gate):
        seen=set();path=[];inversions=0
        while net!='clk':
            require(net not in seen,'Clock cycle detected');seen.add(net)
            require(net in drivers,'Clock not driven by supported native clock structure: '+net)
            name,c,short=drivers[net];path.append(name)
            if short.startswith('icgtp_'):
                require(stop_gate,'Cascaded ICGs are not contracted')
                require(inversions%2==0,'Inverted FF clock polarity')
                return name,path
            require(re.fullmatch(r'(?:clkbuf|buf|clkinv|inv)_\d+',short),'Non-clock native cell in clock path '+name)
            inversions+=int('inv' in short);net=c['pins']['I']
        require(not stop_gate,'FF bypasses all reviewed clock gates')
        require(inversions%2==0,'Inverted ICG input clock polarity')
        return 'clk',path
    records={};consumers={n:[] for n in gates}
    for n,c in ff.items():
        gate,path=trace(c['pins']['CLK'],True)
        require(gate in gates,'Unreviewed ICG at FF '+n)
        consumers[gate].append({'instance':n,'q_net':c['pins']['Q'],'type':c['type'],'clock_path':path})
    for i,(n,c) in enumerate(sorted(gates.items())):
        pins=c['pins'];te,tie=native_constant(pins['TE']);e,etie=native_constant(pins['E'])
        require(te==0,'ICG TE is not directly tied to a native low cell: '+n)
        require(e!=0,'Disabled constant-zero gate cannot qualify active FF clock coverage: '+n)
        _,input_path=trace(pins['CLK'],False)
        mapped_gate=mapped['gates'][n]
        require(e==mapped_gate['enable_constant'],'ICG enable constant classification changed: '+n)
        mapped_members={(x['instance'],canonical(x['q_net'])) for x in mapped_gate['consumers']}
        require({(x['instance'],x['q_net']) for x in consumers[n]}==mapped_members and consumers[n], 'ICG state membership changed: '+n)
        records[n]={'report_id':f'g{i:03d}','type':c['type'],'pins':pins,'TE_native_zero':True,
                    'TE_tie_instance':tie,'enable_constant':e,'enable_tie_instance':etie,
                    'clock_input_path':input_path,'consumers':sorted(consumers[n],key=lambda x:x['instance'])}
    always=mapped['always_gate'];require(always in records,'Missing balancing ICG')
    require(records[always]['enable_constant']==1,'Balancing ICG must be natively tied high')
    actual_direct={c['q_net'] for c in consumers[always]}
    require(actual_direct=={canonical(q) for q in contract['balanced_direct_state_qnets']},'Balancing gate state membership differs from contract')
    require(len(actual_direct)==expected['balanced_direct_flip_flops'],'Wrong balancing-gate FF count')
    require(sum(g['enable_constant'] is None for g in records.values())==expected['functional_clock_gates'],'Dynamic gate count differs from contract')
    result={'schema_version':2,'flip_flops':len(ff),'clock_gates':len(gates),'always_gate':always,
            'always_gate_fanout':len(actual_direct),'dynamic_clock_gates':expected['functional_clock_gates'],
            'all_test_enables_native_zero':True,'all_ff_clocked_by_one_reviewed_icg':True,
            'all_icg_inputs_primary_clk':True,'FF_clock_pins':sorted(n+'/CLK' for n in ff),
            'gates':records}
    if catalogue is not None:
        result['registered_serial_origin']=registered_serial_origin(cells,canonical,contract,catalogue)
        result['reset_checks']=reset_inventory(ff,catalogue)
    return result

def slack_values(text):
    return [float(x) for x in re.findall(r'([-+]?\d+(?:\.\d+)?)\s+slack \((?:MET|VIOLATED)\)',text)]


def registered_serial_origin(cells, canonical, contract, catalogue):
    """Prove both TX consumers originate at the contracted native serial FF Q."""
    serial_q=canonical('core.phy_tx')
    require('core.phy_tx' in contract['state_regions'],'Contract lacks the registered serial state')
    sources=[n for n,c in cells.items() if '__dff' in c['type'] and c['pins'].get('Q')==serial_q]
    require(len(sources)==1,'Serial state is not exactly one native FF Q')
    source=sources[0];drivers={};output_sources={}
    for name,c in cells.items():
        master=catalogue['masters'].get(c['type'])
        if master is not None:
            directions={pin:v['attributes'].get('direction') for pin,v in master['semantics']['pins'].items()}
        elif c['type']==contract['macro']['cell']:
            directions=contract['macro']['pins']
        else:
            require(set(c['pins'])<={'VDD','VSS','VNW','VPW','VDPWR','VGND'},'Uncatalogued signal cell in final serial proof: '+name)
            directions={}
        for pin,direction in directions.items():
            if direction=='output' and pin in c['pins']:
                output_sources.setdefault(c['pins'][pin],[]).append((name,pin))
    require(output_sources.get(serial_q)==[(source,'Q')],'Registered serial Q has an unexpected/multiple driver')
    for name,c in cells.items():
        spec=catalogue['masters'].get(c['type'])
        if spec and spec['positive_buffer']:
            output=spec['output_pin']
            if output not in c['pins']:continue
            net=c['pins'][output]
            require(net not in drivers,'Multiple positive-buffer drivers')
            drivers[net]=(name,c['pins'][spec['input_pin']],c['type'])
    def trace(net):
        seen=set();path=[]
        while net!=serial_q:
            require(net not in seen,'Loop in serial output path');seen.add(net)
            require(net in drivers,'Serial path contains combinational decode, inversion, tristate, or a different source: '+net)
            name,next_net,typ=drivers[net]
            require(output_sources.get(net)==[(name,catalogue['masters'][typ]['output_pin'])],'Serial buffer net has another driver')
            net=next_net;path.append({'instance':name,'master':typ})
        return path
    macro=contract['macro']['instance_name'];require(macro in cells,'Missing contracted PHY instance')
    phy_net=cells[macro]['pins']['din'];monitor=canonical('uo_out[6]')
    return {'proved':True,'source_q_net':serial_q,'source_instance':source,'source_master':cells[source]['type'],
            'native_FF_source':True,'positive_buffers_and_aliases_only':True,
            'phy_din':{'pin':macro+'/din','net':phy_net,'buffers':trace(phy_net)},
            'tx_monitor':{'port':'uo_out[6]','net':monitor,'buffers':trace(monitor)}}


def reset_inventory(ffs,catalogue):
    """Identify every native reset check and all clocked RX reset endpoints."""
    records={}
    for name,cell in sorted(ffs.items()):
        require(cell['type'] in catalogue['masters'],'FF master absent from reviewed Liberty catalogue')
        spec=catalogue['masters'][cell['type']]['semantics']
        dynamic=cell['pins']['Q'].startswith('core.rx.')
        found=False
        for pin,pin_spec in sorted(spec['pins'].items()):
            kinds={a.get('timing_type','').split('_')[0] for a in pin_spec['timing_arcs']}
            if not kinds & {'recovery','removal'}:continue
            require(pin in cell['pins'],'Native reset pin missing from final FF')
            require({'recovery','removal'}<=kinds,'Incomplete native recovery/removal model at '+name+'/'+pin)
            found=True
            key=f'r{len(records):03d}'
            records[key]={'instance':name,'pin':pin,'q_net':cell['pins']['Q'],'master':cell['type'],
                          'dynamic_RX_reset':dynamic,'has_recovery':True,'has_removal':True}
        if dynamic:require(found,'RX state has no native recovery/removal model: '+name)
    require(any(r['dynamic_RX_reset'] for r in records.values()),'No clocked RX reset endpoints identified')
    return records
