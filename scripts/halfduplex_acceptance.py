#!/usr/bin/env python3
"""Exact, source-bound v2 digital inventory shared by runners and release auditors.

Public-pin cases use two real DUT instances where stated. The seven counter
boundary cases deliberately seed RTL state and are a separate suite. Neither
behavioral PHY tests nor nominal specify arcs qualify analog/PEX/STA behavior.
"""
from pathlib import Path
import hashlib,json,re,subprocess,sys
ROOT=Path(__file__).resolve().parents[1]
DESIGN='gf180-diff8-halfduplex-v2'
RTL=['rtl/diff8_uart_tx.v','rtl/diff8_uart_rx.v','rtl/diff8_digital.v','rtl/tt_um_dvirdc_gf180_diff8.v']
BASELINE=['SPI identity and reset']+[f'local shared-pair self-echo pattern={p} boost={b}' for b in range(2) for p in range(5)]
for b in range(2):
 BASELINE += [f'remote reply one-bit corruption boost={b}',f'remote reply bad framing boost={b}']+[f'remote shared-pair fault={j} boost={b}' for j in (1,2,3,5)]
BASELINE += [f'normal TX ignores local echo boost={b}' for b in range(2)]+[f'independent RX clock factor={f:.2f}' for f in (.98,1.,1.02)]+['normal receive overrun','zero-length cannot falsely PASS','invalid divider','active config guard and abort','reset during transmission','project deselection','clear and restart','all 255 PRBS bytes independently decoded at TX pins','no stale PASS after boost change']
for b in range(2):BASELINE += [f'mid-test disconnect boost={b}',f'25 kbit/s divider boost={b}']
BASELINE += [f'RX-busy start rejected boost={b}' for b in range(2)]+['truncated control transaction']
TWO_NODE=['shared_idle_and_reset']+[f'normal_{d}_boost{b}' for d in ('a_to_b','b_to_a') for b in range(2)]+['reset_releases_mid_frame','ena_releases_mid_frame','guarded_frame_timing_div1','guarded_frame_timing_div4','busy_commands_rejected','rx_busy_send_rejected','coherent_snapshot_during_activity']+[f'remote_echo_{d}_pattern{p}_boost{b}' for d in ('a_to_b','b_to_a') for p in range(5) for b in range(2)]+['remote_absence_cannot_accept_self_echo','remote_reply_corruption','remote_reply_bad_stop','remote_peer_loss_after_progress','simultaneous_launch_exposes_contention','invalid_mode_rejected','remote_echo_a_to_b_clock_minus1pct','remote_echo_b_to_a_clock_minus1pct','remote_echo_large_divisor_turnaround']
BOUNDARY=['checked_byte_saturates','payload_bits_derived_saturate','error_byte_saturates','error_bits_add_saturates','framing_saturates','overrun_saturates','snapshot_full_width_coherent']
HOST=sorted(['test_default_echo_waits_before_send','test_large_divisor_uses_current_registers','test_guard_rounds_up_at_actual_clock','test_no_byte_returns_without_delay_or_send','test_invalid_divisor_does_not_transmit','test_send_rejects_active_receiver','test_configuration_writes_mode_and_little_endian_target','test_actual_clock_must_be_valid'])
INVENTORY={'baseline_public':BASELINE,'two_node_public':TWO_NODE,'rtl_seeded_boundaries':BOUNDARY,'host_protocol':HOST}
assert [len(x) for x in INVENTORY.values()]==[44,41,7,8]
TOPS={'baseline_public':('tb','sim/tb.sv',[]),'two_node_public':('tb_halfduplex','sim/tb_halfduplex.sv',[]),'rtl_seeded_boundaries':('tb_counter_boundaries','sim/tb_halfduplex.sv',['-DRTL_COUNTER_BOUNDARIES'])}
SOURCE_FILES=RTL+['sim/phy_behavioral.v','sim/tb.sv','sim/tb_halfduplex.sv','scripts/halfduplex_acceptance.py','scripts/test_rtl.py','scripts/test_routed.py','tools/test_regions_mapped.py','host/diff8.py','host/test_diff8.py']
def require(ok,msg):
 if not ok:raise ValueError(msg)
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def canonical(obj):return json.dumps(obj,sort_keys=True,separators=(',',':')).encode()
def inventory_sha():return hashlib.sha256(canonical(INVENTORY)).hexdigest()
def relative(p):return str(Path(p).resolve().relative_to(ROOT))
def path(name):
 p=Path(name)
 if str(p).startswith('/work/'):p=ROOT/str(p)[6:]
 elif not p.is_absolute():p=ROOT/p
 return p.resolve()
def hashes(files):return {relative(p):sha(p) for p in sorted(set(map(Path,files)))}
def source_hashes():return hashes([ROOT/f for f in SOURCE_FILES])
def verify_hashes(mapping):
 require(isinstance(mapping,dict) and bool(mapping),'Missing evidence/source hashes')
 for name,digest in mapping.items():
  p=path(name);require(p.is_file() and sha(p)==digest,'Changed or missing evidence: '+name)
def new_attempt(base):
 base.mkdir(parents=True,exist_ok=True)
 for i in range(1,10000):
  out=base/f'attempt-{i:03d}'
  if not out.exists():out.mkdir();return out
 raise ValueError('Too many attempts')
def parse_log(text,suite,returncode):
 expected=INVENTORY[suite]
 if suite=='host_protocol':
  ids=re.findall(r'^(test_\w+) \([^\n]+\) \.\.\. ok$',text,re.M)
  ok=returncode==0 and ids==expected and re.search(r'^Ran 8 tests in ',text,re.M) and re.search(r'^OK$',text,re.M) and not re.search(r'skipped|FAIL|ERROR',text,re.I)
 else:
  rows=re.findall(r'^PASS (\d+) (.+)$',text,re.M);ids=[x[1] for x in rows]
  counts=re.findall(r'^ALL_PASS tests=(\d+)$',text,re.M)
  ok=returncode==0 and ids==expected and [int(x[0]) for x in rows]==list(range(1,len(expected)+1)) and counts==[str(len(expected))] and not re.search(r'^FAIL|FATAL|SKIP',text,re.M)
 return {'passed':bool(ok),'case_ids':ids,'tests':len(ids),'returncode':returncode}
def run_suite(out,suite,inputs,flags=(),timeout=600):
 top,bench,extra=TOPS[suite];exe=out/(suite+'.vvp');cl=out/('compile-'+suite+'.log');sl=out/('simulation-'+suite+'.log')
 cmd=['iverilog','-g2012','-Wall',*flags,*extra,'-s',top,'-o',str(exe),*map(str,inputs),str(ROOT/bench)]
 c=subprocess.run(cmd,capture_output=True,text=True);cl.write_text(c.stdout+c.stderr)
 if c.returncode:r=subprocess.CompletedProcess([],c.returncode,'','Compile failed; simulation not run.\n')
 else:
  try:r=subprocess.run(['vvp',str(exe)],capture_output=True,text=True,timeout=timeout)
  except subprocess.TimeoutExpired as e:
   decode=lambda x:x.decode(errors='replace') if isinstance(x,bytes) else x or ''
   r=subprocess.CompletedProcess([],124,decode(e.stdout),decode(e.stderr)+'\nSimulation timeout.\n')
 sl.write_text(r.stdout+r.stderr);rec=parse_log(sl.read_text(),suite,r.returncode)
 rec.update({'compile_returncode':c.returncode,'compile_log':relative(cl),'simulation_log':relative(sl),'compile_command':cmd,'unsupported_ifnone_notices':c.stderr.count('ifnone with an edge-sensitive path is not supported')})
 print(suite+': '+json.dumps({k:rec[k] for k in ('passed','tests','returncode')}),flush=True)
 return rec

def verify_suites(obj,expected):
 require(set(obj)==set(expected),'Missing, unexpected, or skipped suite')
 for name in expected:
  record=obj[name];log=path(record['simulation_log']);actual=parse_log(log.read_text(),name,record['returncode'])
  require(record.get('compile_returncode',0)==0,'Compilation failed: '+name)
  require(actual['passed'] and all(record.get(k)==v for k,v in actual.items()),'Incomplete or altered test results: '+name)
  require(record.get('passed') is True,'Suite did not pass: '+name)

def validate_summary(summary_path,kind):
 p=path(summary_path);o=json.loads(p.read_text())
 require(o.get('schema_version')==2 and o.get('design_id')==DESIGN and o.get('kind')==kind,'Wrong digital evidence schema/design/kind')
 require(o.get('passed') is True and o.get('inventory')==INVENTORY and o.get('inventory_sha256')==inventory_sha(),'Wrong or incomplete mandatory inventory')
 require(o.get('source_sha256')==source_hashes(),'Digital test sources changed')
 require(o.get('inputs_unchanged') is True,'Inputs changed during simulation')
 verify_hashes(o['files_sha256']);verify_hashes(o['input_sha256'])
 siminputs=o['simulation_inputs']
 require(len(siminputs)==len(set(siminputs)),'Duplicate simulation input')
 for n in siminputs:require(n in o['files_sha256'],'Unbound simulation input '+n)
 if kind=='rtl':require(siminputs==RTL+['sim/phy_behavioral.v'],'Wrong RTL compilation inputs')
 else:
  chain=o['copy_chain'];require(isinstance(chain,list) and len(chain)==(7 if kind=='actual_mapped' else 3),'Incomplete original-to-copy chain')
  require(len({x['source'] for x in chain})==len(chain) and len({x['copy'] for x in chain})==len(chain),'Duplicate source/copy chain')
  for item in chain:
   require(o['input_sha256'].get(item['source'])==item['sha256'] and o['files_sha256'].get(item['copy'])==item['sha256'],'Broken original-to-copy hash binding')
   require(sha(path(item['source']))==sha(path(item['copy']))==item['sha256'],'Original/copy content mismatch')
  names={Path(x['copy']).name:x['copy'] for x in chain}
  netname='tt_um_dvirdc_gf180_diff8.nl.v' if kind=='actual_mapped' else Path(next(x['source'] for x in chain if x['source'].endswith('.pnl.v'))).name
  require(siminputs==[names[netname],'sim/phy_behavioral.v',names['primitives.v'],names['gf180mcu_fd_sc_mcu7t5v0.v']],'Wrong netlist/model compilation inputs')
 modes=[(None,o['suites'])] if kind!='routed' else [(mode,x['suites']) for mode,x in o['modes'].items()]
 for mode,suites in modes:
  for name,rec in suites.items():
   if name=='host_protocol':continue
   top,bench,extra=TOPS[name]
   flags=[] if kind=='rtl' else ['-DFUNCTIONAL'] if kind=='actual_mapped' else ['-DUSE_POWER_PINS','-DFUNCTIONAL' if mode=='functional' else '-gspecify']
   cmd=rec['compile_command'];prefix=['iverilog','-g2012','-Wall',*flags,*extra,'-s',top,'-o']
   require(cmd[:len(prefix)]==prefix,'Wrong compile flags/top for '+name)
   require(Path(cmd[len(prefix)]).suffix=='.vvp','Missing explicit simulator output')
   require([relative(path(x)) for x in cmd[len(prefix)+1:]]==siminputs+[bench],'Compile command does not use bound input chain')

 for collection in ([o['suites']] if kind!='routed' else [x['suites'] for x in o['modes'].values()]):
  for rec in collection.values():
   for key in ('compile_log','simulation_log'):
    if key in rec:require(rec[key] in o['files_sha256'],'Unbound suite log '+rec[key])
 if kind=='rtl':
  verify_suites(o['suites'],INVENTORY);require(o['tests']==100 and o['public_tests']==85 and o['boundary_tests']==7 and o['host_tests']==8,'Wrong RTL case totals')
 elif kind=='actual_mapped':
  verify_suites(o['suites'],('baseline_public','two_node_public'));require(o['tests']==85 and o['boundary_tests']==0,'Wrong mapped case totals')
 elif kind=='routed':
  require(set(o['modes'])=={'functional','nominal_specify'} and o.get('all_modes_passed') is True,'Both routed modes required')
  for mode,data in o['modes'].items():
   verify_suites(data['suites'],('baseline_public','two_node_public'));require(data['passed'] is True and data['tests']==85,'Incomplete routed mode '+mode)
  require(o['tests']==85 and o['boundary_tests']==0,'Wrong routed case totals')
 else:raise ValueError('Unknown evidence kind')
 return o

def validate_all_digital(run,rtl_summary_path,actual_mapped_summary_path):
 run=path(run);rtlpath=path(rtl_summary_path);mappedpath=path(actual_mapped_summary_path);routedpath=ROOT/'build/rtl'/run.name/'summary.json'
 rtl=validate_summary(rtlpath,'rtl');mapped=validate_summary(mappedpath,'actual_mapped');routed=validate_summary(routedpath,'routed')
 require(path(mapped['run'])==run and path(routed['run'])==run,'Digital evidence belongs to a different physical run')
 synth=list(run.glob('*-yosys-synthesis'));require(len(synth)==1,'Expected one synthesis stage')
 nl=synth[0]/'tt_um_dvirdc_gf180_diff8.nl.v';nj=nl.with_suffix('.v.json')
 require(mapped['netlist_sha256']==sha(nl) and mapped['netlist_json_sha256']==sha(nj),'Actual mapped netlist changed')
 require({path(x['source']) for x in mapped['copy_chain'] if x['source'].endswith(('.nl.v','.nl.v.json'))}=={nl,nj},'Mapped copy chain belongs to a different run')
 filled=list(run.glob('*-openroad-fillinsertion/*.pnl.v'));require(len(filled)==1 and routed['netlist_sha256']==sha(filled[0]),'Actual routed netlist changed')
 require([path(x['source']) for x in routed['copy_chain'] if x['source'].endswith('.pnl.v')]==filled,'Routed copy chain belongs to a different run')
 sys.path.insert(0,str(ROOT/'tools'))
 from design_contract import load_contract
 contract=load_contract(ROOT/'physical/design_2pin.json')
 require(mapped['design_contract_sha256']==contract['_binding']['sha256'],'Mapped contract changed')
 verify_synthesis_binding(synth[0],contract)
 expected=contract['expected_mapping'];actual=mapped['structural']
 require(actual==derive_structure(nj,contract),'Mapped structural proof differs from actual JSON')
 require(actual['flip_flops']==expected['flip_flops'] and actual['clock_gates']==expected['total_clock_gates'] and actual['always_gate_fanout']==expected['balanced_direct_flip_flops'],'Actual mapped inventory differs from contract')
 require(actual['all_ff_clocked_by_one_icg'] is True and actual['all_test_enables_zero'] is True and actual['all_icg_inputs_primary_clk'] is True and actual['exact_direct_state_membership'] is True,'Unsafe clock topology')
 files={}
 for p,o in ((rtlpath,rtl),(mappedpath,mapped),(routedpath,routed)):
  for name,digest in {**o['files_sha256'],relative(p):sha(p)}.items():
   require(name not in files or files[name]==digest,'Conflicting evidence binding');files[name]=digest
 files.update(source_hashes());verify_hashes(files)
 return {'schema_version':2,'design_id':DESIGN,'passed':True,'inventory':INVENTORY,'inventory_sha256':inventory_sha(),'rtl_tests':100,'public_tests_per_mode':85,'rtl_seeded_boundary_tests':7,'host_tests':8,'mapped_tests':85,'routed_modes':{'functional':85,'nominal_specify':85},'structural':actual,'files_sha256':dict(sorted(files.items())),'scope':'Digital behavioral PHY; two actual DUTs for two-node cases. Seven seeded counter cases are RTL-only. Routed nominal specify is partial placeholder-arc simulation, not SDF; nine-corner STA, clock audit and analog qualification are separate.'}

def derive_structure(nj,contract):
 """Independently derive scalar clock consumers from actual Yosys JSON bits."""
 m=json.loads(Path(nj).read_text())['modules'][contract['top']];cells=m['cells'];nets=m['netnames'];clk=m['ports']['clk']['bits']
 ffs={n:c for n,c in cells.items() if '__dff' in c['type']};gates={n:c for n,c in cells.items() if '__icgtp_' in c['type']}
 low={'0'};high={'1'}
 for c in cells.values():
  if re.search(r'__tiel(?:_|$)',c['type']):low.update(c['connections']['ZN'])
  if re.search(r'__tieh(?:_|$)',c['type']):high.update(c['connections']['Z'])
 def scalar(bits):require(len(bits)==1,'Non-scalar state/clock pin');return bits[0]
 qb={q:scalar(nets[q]['bits']) for q in contract['state_regions']}
 require(len(set(qb.values()))==len(qb),'State aliases must be unique')
 actualq={scalar(c['connections']['Q']) for c in ffs.values()}
 require(actualq==set(qb.values()) and len(ffs)==len(qb),'Exact FF Q state inventory mismatch')
 reverse={bit:q for q,bit in qb.items()};assigned=set();records={}
 for name,c in sorted(gates.items()):
  p=c['connections'];require(p['CLK']==clk and all(x in low for x in p['TE']),'Non-primary clock or enabled ICG test input')
  consumers={n:reverse[scalar(ff['connections']['Q'])] for n,ff in ffs.items() if ff['connections']['CLK']==p['Q']}
  require(consumers and not (set(consumers)&assigned),'Empty or duplicate clock consumption');assigned.update(consumers)
  records[name]={'type':c['type'],'fanout':len(consumers),'consumer_qnets':sorted(consumers.values())}
 require(assigned==set(ffs),'FF bypasses native ICG')
 always=gates['balanced_always_icg'];require(all(x in high for x in always['connections']['E']),'Always gate not enabled')
 direct=records['balanced_always_icg'];require(set(direct['consumer_qnets'])==set(contract['balanced_direct_state_qnets']),'Changed exact always-enabled state membership')
 exp=contract['expected_mapping'];require(len(ffs)==exp['flip_flops'] and len(gates)==exp['total_clock_gates'] and direct['fanout']==exp['balanced_direct_flip_flops'],'Mapping count mismatch')
 # Registered UART guarantee: both sinks trace to the same native FF Q
 # through only explicitly verified positive buffers, never Boolean decoding.
 from design_contract import repair_catalogue
 catalogue_paths=[ROOT/n for n in contract['other_inputs_sha256'] if n.endswith('/repair-family-proof/catalogue.json')]
 require(len(catalogue_paths)==1,'Exactly one contract-bound repair family catalogue required')
 catalogue,catalogue_files,libraries=repair_catalogue(catalogue_paths[0],contract)
 serial=scalar(nets['core.phy_tx']['bits']);macro=cells[contract['macro']['instance_name']]
 serial_ffs=[(name,c) for name,c in ffs.items() if c['connections']['Q']==[serial]]
 require(len(serial_ffs)==1,'UART serial state must originate at exactly one native FF Q')
 drivers={}
 for name,c in cells.items():
  for pin,direction in c['port_directions'].items():
   if direction=='output':
    for bit in c['connections'][pin]:drivers.setdefault(bit,[]).append((name,pin))
 require(drivers.get(serial)==[(serial_ffs[0][0],'Q')],'UART Q net has another driver')
 def serial_path(bit):
  result=[];seen=set()
  while bit!=serial:
   require(bit not in seen,'Cycle in UART output buffer path');seen.add(bit)
   sources=drivers.get(bit,[]);require(len(sources)==1,'UART output path has missing/multiple drivers')
   name,pin=sources[0];cell=cells[name];entry=catalogue['masters'].get(cell['type'],{})
   require(entry.get('positive_buffer') is True and pin==entry.get('output_pin'),'UART output path contains decoding, inversion, tristate, or unverified cell')
   incoming=scalar(cell['connections'][entry['input_pin']]);result.append({'instance':name,'type':cell['type'],'input_pin':entry['input_pin'],'output_pin':pin,'input_bit':incoming,'output_bit':bit});bit=incoming
  return result
 din_path=serial_path(scalar(macro['connections']['din']));raw_path=serial_path(m['ports']['uo_out']['bits'][6])
 require('core.phy_tx' in contract['balanced_direct_state_qnets'] and serial_ffs[0][1]['connections']['CLK']==always['connections']['Q'],'Registered UART output must remain on the always-enabled native clock gate')
 registered={'ff_instance':serial_ffs[0][0],'ff_type':serial_ffs[0][1]['type'],'q_net':'core.phy_tx','phy_din_positive_buffer_path':din_path,'tx_raw_positive_buffer_path':raw_path,'same_registered_ff_source':True,'clocked_by_always_gate':True,'combinational_serial_decode_absent':True,'catalogue_files_sha256':catalogue_files,'library_files_sha256':libraries}

 return {'flip_flops':len(ffs),'clock_gates':len(gates),'always_gate_fanout':direct['fanout'],'all_ff_clocked_by_one_icg':True,'all_test_enables_zero':True,'all_icg_inputs_primary_clk':True,'exact_direct_state_membership':True,'registered_serial':registered,'gate_consumers':records}

def verify_synthesis_binding(step,contract):
 p=Path(step)/'balanced_clock_inventory.json';j=json.loads(p.read_text())
 require(j.get('discovery_only') is False and j['observed_mapping']==contract['expected_mapping'],'Unreviewed or discovery-only synthesis')
 require(j['contract']['sha256']==contract['_binding']['sha256'],'Synthesis contract changed')
 observed={relative(path(n)):d for n,d in j['rtl_inputs_sha256'].items()}
 require(observed=={n:sha(ROOT/n) for n in RTL},'Synthesis used different RTL')
 verify_hashes(observed)
 require(j['synthesis_driver_sha256']==sha(ROOT/'tools/synthesize_balanced_clockgate.py'),'Synthesis driver changed')
 return p
