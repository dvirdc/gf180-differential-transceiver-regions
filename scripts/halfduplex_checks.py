#!/usr/bin/env python3
"""Exact interface and primitive-LVS checks for the two-pin GF26e design."""
import re

PHY_PINS = {'din':'input','boost':'input','tx_en':'input','dout':'output',
            'busp':'inout','busn':'inout','VDPWR':'inout','VGND':'inout'}
PHY_DEVICES = {'nfet_03v3':13,'pfet_03v3':13,'ppolyf_u_1k':13}

def require(ok, message):
    if not ok:
        raise ValueError(message)

def validate_metadata(metadata):
    p=metadata['project']; pins=metadata['pinout']
    require(p['tiles']=='1x2' and p['analog_pins']==2 and p['uses_vapwr'] is False,
            'Two-pin release requires 1x2, two analog pins and no VAPWR')
    require(p['top_module']=='tt_um_dvirdc_gf180_diff8' and p['clock_hz']==1600000,
            'Unexpected top module or supported clock')
    require(pins['ua[0]']=='BUS_P' and pins['ua[1]']=='BUS_N', 'Shared-pair pin mapping changed')
    require(all(not v for k,v in pins.items() if re.fullmatch(r'ua\[[2-7]\]',k)),
            'Unused analog pins must remain unassigned')
    require(pins['uio[0]']=='BOOST_MONITOR' and pins['uio[1]']=='TX_ENABLE',
            'Boost/TX enable monitors missing')
    require(all(pins[f'ua[{i}]']=='' for i in range(2,6)), 'Required unused analog pin entries missing')
    return True

def validate_phy_connections(netlist):
    """Read actual routed structural ports, not metadata or a behavioral stub."""
    clean=re.sub(r'/\*.*?\*/|//[^\n]*','',netlist,flags=re.S)
    instances=re.findall(r'\bgf180_diff_phy\s+(\\?[^\s(]+)\s*\((.*?)\)\s*;',clean,re.S)
    require(len(instances)==1, 'Expected one actual analog PHY instance')
    instance,body=instances[0]
    require(instance.lstrip('\\')=='phy','Unexpected physical PHY instance')
    pairs=re.findall(r'\.(\w+)\s*\(([^()]*)\)',body)
    require(len(pairs)==len(PHY_PINS) and len(dict(pairs))==len(pairs), 'Malformed/duplicate PHY ports')
    ports={k:re.sub(r'\s+','',v).lstrip('\\') for k,v in pairs}
    require(set(ports)==set(PHY_PINS), 'PHY ports do not match the two-pin contract')
    # Remove only module headers and pure net/port declarations. Keep every
    # alias/initializer expression so a whole-bus load cannot hide behind a
    # scalar alias. Routed flat netlists need precisely two functional ua uses.
    functional=re.sub(r'\bmodule\s+\S+\s*\(.*?\)\s*;', '', clean, flags=re.S)
    def pure_declaration(match):
        declaration=match[0]
        return '' if not re.search(r'[=(){}#]',declaration) else declaration
    functional=re.sub(r'\b(?:input|output|inout|wire|tri|supply0|supply1)\b[^;]*;',
                      pure_declaration,functional)
    tokens=re.findall(r'\\[^\s]+|[a-zA-Z_$][a-zA-Z0-9_$]*|[0-9]+|[^\s]',functional)
    ua_references=[]
    for i,token in enumerate(tokens):
        require(not (token.startswith('\\') and (token[1:]=='ua' or token[1:].startswith('ua['))),
                'Escaped analog bus identifiers are unsupported or ambiguous')
        if token!='ua':
            continue
        tail=tokens[i+1:i+4]
        require(len(tail)==3 and tail[0]=='[' and tail[2]==']' and tail[1] in ('0','1'),
                'Whole-bus aliases, slices or extra analog pads are not allowed')
        ua_references.append(tail[1])
    require(sorted(ua_references)==['0','1'], 'Analog pads have additional loads, drivers or connections')
    require(ports['busp']=='ua[0]' and ports['busn']=='ua[1]', 'PHY is not connected to ua[0:1]')
    require(ports['VDPWR']=='VDPWR' and ports['VGND']=='VGND', 'PHY supplies changed')
    require(not any(re.search(r'ua\[[2-7]\]',v) for v in ports.values()), 'PHY uses additional analog pins')
    require(all(ports[k] and not re.search(r"1'[bhdo]",ports[k]) for k in ('din','boost','tx_en','dout')),
            'PHY control/receive ports must connect to functional nets')
    return ports

def validate_phy_lvs(report, macro):
    """Require the PHY-specific primitive summary and exact equivalent pin lists."""
    require(macro['cell']=='gf180_diff_phy' and macro['instance_name']=='phy', 'Wrong analog identity')
    require(macro['pins']==PHY_PINS and macro['device_counts']==PHY_DEVICES, 'Unreviewed analog interface/device inventory')
    header=r'Circuit 1:\s+gf180_diff_phy\s*\|Circuit 2:\s+gf180_diff_phy\s*\n'
    blocks=re.findall(r'Subcircuit summary:\s*\n'+header+r'(.*?)(?=Subcircuit pins:)',report,re.S)
    require(len(blocks)==1, 'Missing or ambiguous full analog subcircuit summary')
    block=blocks[0]
    rows=re.findall(r'^\s*(\w+) \((\d+)\)\s*\|\s*(\w+) \((\d+)\)\s*$',block,re.M)
    require(len(rows)==3, 'Analog primitive inventory contains missing/extra/merged device classes')
    left={a:int(n) for a,n,b,m in rows}; right={b:int(m) for a,n,b,m in rows}
    require(left==right==PHY_DEVICES, 'Physical/reference analog primitive inventories differ')
    totals=re.findall(r'Number of devices:\s+(\d+)\s*\|Number of devices:\s+(\d+)',block)
    nets=re.findall(r'Number of nets:\s+(\d+)\s*\|Number of nets:\s+(\d+)',block)
    require(totals==[('39','39')] and nets==[('22','22')], 'PHY device/net totals differ')
    require('Netlists match uniquely.' in block, 'Analog circuit does not match uniquely')
    pinblocks=re.findall(r'Subcircuit pins:\s*\n'+header+r'(.*?)Device classes gf180_diff_phy and gf180_diff_phy are equivalent\.',report,re.S)
    require(len(pinblocks)==1 and 'Cell pin lists are equivalent.' in pinblocks[0], 'PHY pin equivalence missing')
    pinrows=re.findall(r'^\s*(\w+)\s*\|\s*(\w+)\s*$',pinblocks[0],re.M)
    require(len(pinrows)==8 and all(a==b for a,b in pinrows) and {a for a,b in pinrows}==set(PHY_PINS),
            'PHY extracted/reference pin lists differ from the reviewed eight-port interface')
    require('Final result: Circuits match uniquely.' in report, 'Full integrated circuit does not match uniquely')
    require(not re.search(r'cell gf180_diff_phy is a black box',report,re.I), 'PHY was blackboxed')
    return {'passed':True,'device_counts':left,'devices':39,'nets':22,
            'pins':sorted(PHY_PINS),'primitive_lvs':True,'pin_lists_equivalent':True}
