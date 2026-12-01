// SPDX-License-Identifier: Apache-2.0
`timescale 1ns/1ps
`default_nettype none
// Host fixture. Tasks access only top-level ports; no DUT state is visible.
module hd_node(input wire clk,inout wire [1:0] pair);
 reg rst_n=0,ena=1; reg [7:0] ui=1; wire [7:0] uo,mon,oe;
 tri [7:0] ua; supply1 vdd;supply0 gnd;
 tran(ua[0],pair[0]);tran(ua[1],pair[1]);
 tt_um_dvirdc_gf180_diff8 dut(.clk(clk),.rst_n(rst_n),.ena(ena),.ui_in(ui),.uio_in(8'b0),.uo_out(uo),.uio_out(mon),.uio_oe(oe),.ua(ua),.VDPWR(vdd),.VGND(gnd));
 task reset;begin rst_n=0;ena=1;ui=1;repeat(12)@(negedge clk);rst_n=1;repeat(12)@(negedge clk);end endtask
 task transfer(input[15:0]req,output[15:0]resp);integer k;begin resp=0;@(negedge clk);ui[0]=0;repeat(8)@(negedge clk);for(k=15;k>=0;k=k-1)begin ui[1]=0;ui[2]=req[k];repeat(8)@(negedge clk);ui[1]=1;repeat(4)@(negedge clk);resp[k]=uo[0];repeat(4)@(negedge clk);end ui[1]=0;repeat(8)@(negedge clk);ui[0]=1;repeat(8)@(negedge clk);end endtask
 task wr(input[6:0]a,input[7:0]d);reg[15:0]r;begin transfer({1'b1,a,d},r);end endtask
 task rd(input[6:0]a,output[7:0]d);reg[15:0]r;begin transfer({1'b0,a,8'b0},r);d=r[7:0];end endtask
 task rd32(input[6:0]a,output[31:0]d);integer k;reg[7:0]v;begin for(k=0;k<4;k=k+1)begin rd(a+7'(k),v);d[k*8+:8]=v;end end endtask
 task config_bist(input integer n,p,b,divisor);begin wr(2,8'(b));wr(4,8'h3c);wr(7,8'(p));wr(8,8'(n));wr(9,0);wr(10,0);wr(11,0);wr(12,8'(divisor));wr(13,8'(divisor>>8));wr(14,1);end endtask
 task done_wait(output[7:0]s);integer n;begin n=0;s=0;while(!s[1]&&n<500)begin rd(6,s);n=n+1;end if(!s[1]||s[0])$fatal(1,"bounded remote completion");end endtask
endmodule
module tb_halfduplex;
 reg ca=0,cb=0;real bh=315.625;always #312.5 ca=~ca;initial begin #123;forever begin #(bh) cb=~cb;end end
 tri[1:0]pair; hd_node a(ca,pair),b(cb,pair);
 reg allow_contention=0,observed_overlap=0,observed_conflict=0;
 reg ext_en=0,ext_bit=1;assign pair[0]=ext_en?ext_bit:1'bz;assign pair[1]=ext_en?~ext_bit:1'bz;
 integer tests=0,i,j,k,dir,pat,boost;reg[7:0]s,v,x,y;reg[31:0]n,bits,e1,e2,tmo,oldn,newn;
 real t_enable,t_start,t_release;reg[7:0]decoded;
 // Armed before SEND, so a launch edge in the same delta cycle as TX_EN
 // cannot escape by racing the enable observer. All TX_RAW events count,
 // including zero-duration glitches; no pulse-width filter is applied.
 reg guard_a=0,guard_b=0,seen_a=0,seen_b=0,started_a=0,started_b=0;
 real period_a,period_b,deadline_a,deadline_b,stop_a,stop_b;
 always @(posedge a.mon[1]) if(guard_a)begin seen_a=1;deadline_a=$realtime+2*period_a;end
 always @(posedge b.mon[1]) if(guard_b)begin seen_b=1;deadline_b=$realtime+2*period_b;end
 always @(a.uo[6]) if(guard_a&&a.rst_n&&a.ena)begin
  if(!started_a)begin
   ck(seen_a&&$realtime>=deadline_a-1,"A no TX_RAW event in idle/full two-bit preguard");
   ck(a.uo[6]===1'b0,"A first guarded event is start falling edge");
   started_a=1;stop_a=$realtime+9*period_a;
  end else if($realtime>stop_a+1)ck(1'b0,"A no TX_RAW event during stop/postguard");
 end
 always @(b.uo[6]) if(guard_b&&b.rst_n&&b.ena)begin
  if(!started_b)begin
   ck(seen_b&&$realtime>=deadline_b-1,"B no TX_RAW event in idle/full two-bit preguard");
   ck(b.uo[6]===1'b0,"B first guarded event is start falling edge");
   started_b=1;stop_b=$realtime+9*period_b;
  end else if($realtime>stop_b+1)ck(1'b0,"B no TX_RAW event during stop/postguard");
 end
 task ck(input bit ok,input string msg);begin if(ok!==1'b1)begin $display("FAIL %s time=%0t",msg,$time);$fatal(1);end end endtask
 task pass(input string id);begin tests=tests+1;$display("PASS %0d %s",tests,id);end endtask
 task reset_both;begin ext_en=0;allow_contention=0;fork a.reset();b.reset();join end endtask
 always @(posedge ca) if(a.rst_n&&b.rst_n)begin
  if(a.mon[1]&&b.mon[1])begin observed_overlap=1;if(!allow_contention)begin $display("OVERLAP tests=%0d a=%h b=%h pair=%b",tests,a.mon,b.mon,pair);$fatal(1,"unintended simultaneous drive");end end
  if(allow_contention&&(pair[0]===1'bx||pair[1]===1'bx))observed_conflict=1;
  if(a.ua[7:2]!==6'bzzzzzz||b.ua[7:2]!==6'bzzzzzz)$fatal(1,"unexpected additional analog pins");
 end
 function[7:0] oracle(input integer p,index);reg[7:0]q;integer z;begin q=8'ha5;for(z=0;z<index;z=z+1)q={q[6:0],q[7]^q[5]^q[4]^q[3]};case(p)0:oracle=q;1:oracle=index%2?8'haa:8'h55;2:oracle=8'h01<<(index%8);3:oracle=~(8'h01<<(index%8));default:oracle=8'h3c;endcase end endfunction
 // Ignore zero-duration combinational launch events; sample a sustained
 // public start. This is UART stimulus synchronization, not analog filtering.
 task start_a;begin @(posedge a.mon[1]);t_enable=$realtime;begin: find_a forever begin @(negedge a.uo[6]);t_start=$realtime;#100;if(a.uo[6]===1'b0)disable find_a;end end end endtask
 task start_b;begin @(posedge b.mon[1]);begin: find_b forever begin @(negedge b.uo[6]);#100;if(b.uo[6]===1'b0)disable find_b;end end end endtask
 task capture_a(input real period);integer z;begin
  period_a=period;seen_a=0;started_a=0;guard_a=1;ck(a.uo[6]===1'b1,"A idle TX_RAW high before command");
  @(posedge a.mon[1]);t_enable=$realtime;@(negedge a.uo[6]);t_start=$realtime;
  ck(t_start-t_enable>=2*period-1,"A two full preguard bits");
  #(0.5*period);ck(pair===2'b10,"A actual start bit/complement sample");#(period);
  for(z=0;z<8;z=z+1)begin decoded[z]=pair[0];ck(pair[1]===~pair[0],"A complementary actual data pair");#(period);end
  ck(pair===2'b01,"A actual stop bit/complement sample");@(negedge a.mon[1]);t_release=$realtime;
  ck(t_release-t_start>=12*period-1,"A full frame and two postguard bits");#100;ck(pair===2'bzz,"A postguard release");guard_a=0;
 end endtask
 task capture_b(input real period);integer z;begin
  period_b=period;seen_b=0;started_b=0;guard_b=1;ck(b.uo[6]===1'b1,"B idle TX_RAW high before command");
  @(posedge b.mon[1]);t_enable=$realtime;@(negedge b.uo[6]);t_start=$realtime;
  ck(t_start-t_enable>=2*period-1,"B two full preguard bits");
  #(0.5*period);ck(pair===2'b10,"B actual start bit/complement sample");#(period);
  for(z=0;z<8;z=z+1)begin decoded[z]=pair[0];ck(pair[1]===~pair[0],"B complementary actual data pair");#(period);end
  ck(pair===2'b01,"B actual stop bit/complement sample");@(negedge b.mon[1]);t_release=$realtime;
  ck(t_release-t_start>=12*period-1,"B full frame and two postguard bits");#100;ck(pair===2'bzz,"B postguard release");guard_b=0;
 end endtask
 task peer_echo(input integer direction,frames,pattern,divisor,corrupt_index);integer q;reg[7:0]d;real period;begin
  period=direction==0?32*bh*divisor:10000.0*divisor;
  for(q=0;q<frames;q=q+1)begin
   if(direction==0)begin @(posedge b.uo[7]);b.rd(5,d);ck(d==oracle(pattern,q),"independent peer request oracle");b.wr(4,q==corrupt_index?d^8'h04:d);#(3*period);b.wr(3,4);wait(b.mon[1]);@(negedge b.mon[1]);end
   else begin @(posedge a.uo[7]);a.rd(5,d);ck(d==oracle(pattern,q),"independent peer request oracle");a.wr(4,q==corrupt_index?d^8'h04:d);#(3*period);a.wr(3,4);wait(a.mon[1]);@(negedge a.mon[1]);end
  end
 end endtask
 task remote_case(input integer direction,pattern,drive,divisor,frames);begin
  reset_both();if(direction==0)begin a.config_bist(frames,pattern,drive,divisor);b.wr(2,8'(drive));b.wr(12,8'(divisor));fork peer_echo(0,frames,pattern,divisor,-1);begin a.wr(3,1);a.done_wait(s);end join a.wr(3,16);a.rd32(16,n);a.rd32(24,e1);a.rd32(28,e2);end
  else begin b.config_bist(frames,pattern,drive,divisor);a.wr(2,8'(drive));a.wr(12,8'(divisor));fork peer_echo(1,frames,pattern,divisor,-1);begin b.wr(3,1);b.done_wait(s);end join b.wr(3,16);b.rd32(16,n);b.rd32(24,e1);b.rd32(28,e2);end
  ck(s[2]&&!s[3]&&n==frames&&e1==0&&e2==0,"actual two-node remote echo exact counters");ck(!a.mon[1]&&!b.mon[1],"both drivers released");
 end endtask
 task bad_reply;integer z;begin @(posedge a.mon[1]);@(negedge a.mon[1]);ext_en=1;ext_bit=1;#30000;ext_bit=0;#10000;for(z=0;z<8;z=z+1)begin ext_bit=(8'ha5>>z)&1;#10000;end ext_bit=0;#10000;ext_bit=1;#30000;ext_en=0;end endtask
 initial begin #3000000000;$fatal(1,"halfduplex timeout");end
 initial begin
  reset_both();ck(pair===2'bzz&&a.oe==3&&b.oe==3&&!a.mon[1]&&!b.mon[1],"idle/reset drive off");pass("shared_idle_and_reset");
  for(dir=0;dir<2;dir=dir+1)for(boost=0;boost<2;boost=boost+1)begin reset_both();if(dir==0)begin a.wr(2,8'(boost));a.wr(4,8'h96);a.wr(3,4);wait(b.uo[7]);b.rd(5,v);a.rd(6,s);end else begin b.wr(2,8'(boost));b.wr(4,8'h96);b.wr(3,4);wait(a.uo[7]);a.rd(5,v);b.rd(6,s);end ck(v==8'h96&&!s[5],"normal directional byte/no own echo");pass($sformatf("normal_%s_boost%0d",dir==0?"a_to_b":"b_to_a",boost));end
  for(j=0;j<2;j=j+1)begin reset_both();a.wr(12,16);fork begin a.wr(3,4);end begin start_a();#400000;if(j==0)a.rst_n=0;else a.ena=0;#100;ck(!a.mon[1]&&pair===2'bzz,"asynchronous disable releases in-flight pair");end join pass(j==0?"reset_releases_mid_frame":"ena_releases_mid_frame");end
  for(j=1;j<=4;j=j+3)begin
   reset_both();a.wr(12,8'(j));a.wr(4,8'h69);fork capture_a(10000.0*j);a.wr(3,4);join ck(decoded==8'h69,"A guarded frame payload");
   reset_both();b.wr(12,8'(j));b.wr(4,8'h96);fork capture_b(32*bh*j);b.wr(3,4);join ck(decoded==8'h96,"B guarded frame payload");
   pass($sformatf("guarded_frame_timing_div%0d",j));
  end
  // Every rejected command occurs while a long UART transfer is still active.
  for(j=0;j<7;j=j+1)begin reset_both();a.wr(12,32);a.wr(4,8'h96);a.wr(3,4);case(j)0:a.wr(3,1);1:a.wr(3,2);2:a.wr(3,4);3:a.wr(2,1);4:a.wr(12,1);5:a.wr(14,1);6:a.wr(4,8'h55);endcase a.rd(6,s);ck(s[7]&&s[3]&&a.mon[1],"busy operation rejected without truncating TX");a.rd(4,v);ck(v==8'h96,"busy TX data preserved");end pass("busy_commands_rejected");
  reset_both();a.wr(12,32);b.wr(12,32);fork begin b.wr(3,4);end begin start_b();#100000;a.rd(15,v);ck(v[1],"public RX busy before SEND attempt");a.wr(3,4);a.rd(6,s);ck(s[7]&&s[3]&&!a.mon[1],"RX-busy SEND rejected");end join pass("rx_busy_send_rejected");
  reset_both();b.ena=0;a.wr(8,8'hff);a.wr(9,8'hff);a.wr(3,1);a.wr(3,16);a.rd32(16,oldn);a.rd32(20,bits);#1000000;a.rd32(16,newn);ck(newn==oldn&&bits==oldn*8,"snapshot remains coherent during activity");a.wr(3,16);a.rd32(16,newn);ck(newn>oldn,"live progress after snapshot");pass("coherent_snapshot_during_activity");
  for(dir=0;dir<2;dir=dir+1)for(pat=0;pat<5;pat=pat+1)for(boost=0;boost<2;boost=boost+1)begin remote_case(dir,pat,boost,1,10);pass($sformatf("remote_echo_%s_pattern%0d_boost%0d",dir==0?"a_to_b":"b_to_a",pat,boost));end
  reset_both();b.ena=0;a.config_bist(2,0,0,1);fork begin @(posedge a.mon[1]);@(negedge a.mon[1]);t_release=$realtime;@(negedge a.uo[2]);ck($realtime-t_release>=32767*625.0&&$realtime-t_release<=32769*625.0,"remote timeout counted only after release");end begin a.wr(3,1);a.done_wait(s);end join a.wr(3,16);a.rd32(16,n);a.rd32(36,tmo);ck(s[3]&&!s[2]&&n==0&&tmo==1,"self TX cannot substitute for absent remote");pass("remote_absence_cannot_accept_self_echo");
  reset_both();a.config_bist(4,0,0,1);fork peer_echo(0,4,0,1,1);begin a.wr(3,1);a.done_wait(s);end join a.wr(3,16);a.rd32(16,n);a.rd32(24,e1);a.rd32(28,e2);ck(s[3]&&!s[2]&&n==4&&e1==1&&e2==1,"exact actual-peer corrupted reply");pass("remote_reply_corruption");
  reset_both();b.ena=0;a.config_bist(2,0,0,1);fork bad_reply();begin a.wr(3,1);a.done_wait(s);end join a.wr(3,16);a.rd32(32,n);$display("BAD_STOP status=%h framing=%0d",s,n);ck(s[3]&&!s[2]&&n>=1,"bad stop from independent fault source");pass("remote_reply_bad_stop");
  reset_both();a.config_bist(4,0,0,1);fork peer_echo(0,2,0,1,-1);begin a.wr(3,1);a.done_wait(s);end join a.wr(3,16);a.rd32(16,n);a.rd32(36,tmo);ck(s[3]&&!s[2]&&n==2&&tmo==1,"peer loss retains exact progress");pass("remote_peer_loss_after_progress");
  reset_both();bh=312.5;observed_overlap=0;observed_conflict=0;allow_contention=1;a.wr(4,0);b.wr(4,8'hff);fork a.wr(3,4);b.wr(3,4);join #200000;ck(observed_overlap&&observed_conflict,"simultaneous launch has no arbitration; conflict exposed");pass("simultaneous_launch_exposes_contention");
  reset_both();a.wr(14,2);a.rd(14,v);a.rd(6,s);ck(v==0&&s[7]&&s[3],"invalid mode rejected");pass("invalid_mode_rejected");
  bh=309.375;remote_case(0,0,0,1,10);pass("remote_echo_a_to_b_clock_minus1pct");remote_case(1,0,1,1,10);pass("remote_echo_b_to_a_clock_minus1pct");
  bh=315.625;remote_case(0,1,1,16,4);pass("remote_echo_large_divisor_turnaround");
  $display("ALL_PASS tests=%0d",tests);$finish;
 end
endmodule
`ifdef RTL_COUNTER_BOUNDARIES
// Explicit RTL-only acceleration: seed boundary states, then stimulate/read
// public pins. Never compiled into mapped/routed suites; no hardware test mode.
module tb_counter_boundaries;
 reg clk=0;always #312.5 clk=~clk;
 tri[1:0] pair;hd_node a(clk,pair);reg en=0,bitval=1;
 assign pair[0]=en?bitval:1'bz;assign pair[1]=en?~bitval:1'bz;
 integer tests=0,k;reg[31:0]v,w;reg[7:0]s;
 task ck(input bit ok,input string msg);if(ok!==1'b1)$fatal(1,"%s",msg);endtask
 task pass(input string id);begin tests=tests+1;$display("PASS %0d %s",tests,id);end endtask
 task rxbyte(input[7:0]d,input bit stop_good);integer z;begin en=1;bitval=1;#20000;bitval=0;#10000;for(z=0;z<8;z=z+1)begin bitval=d[z];#10000;end bitval=stop_good;#10000;bitval=1;#30000;en=0;end endtask
 task begin_remote;begin a.reset();a.config_bist(16,4,0,1);a.wr(4,0);a.wr(3,1);wait(a.mon[1]);@(negedge a.mon[1]);@(negedge clk);end endtask
 task snap_read(input[6:0]address,output[31:0]d);begin a.wr(3,16);a.rd32(address,d);end endtask
 initial begin #500000000;$fatal(1,"seeded boundary timeout");end
 initial begin
  begin_remote();a.dut.core.checked_bytes=32'hffffffff;rxbyte(0,1);a.wr(3,8);snap_read(16,v);a.rd(6,s);ck(v==32'hffffffff&&s[6]&&!s[2],"checked byte saturation/overflow");pass("checked_byte_saturates");
  begin_remote();a.dut.core.checked_bytes=32'h1fffffff;rxbyte(0,1);a.wr(3,8);snap_read(16,v);a.rd32(20,w);ck(v==32'h20000000&&w==32'hffffffff,"derived payload bits saturate at 32 bits");pass("payload_bits_derived_saturate");
  begin_remote();a.dut.core.error_bytes=32'hffffffff;rxbyte(1,1);a.wr(3,8);snap_read(24,v);a.rd(6,s);ck(v==32'hffffffff&&s[6]&&!s[2],"error-byte saturation/overflow");pass("error_byte_saturates");
  begin_remote();a.dut.core.error_bits=32'hfffffffe;rxbyte(8'hff,1);a.wr(3,8);snap_read(28,v);a.rd(6,s);ck(v==32'hffffffff&&s[6]&&!s[2],"multi-bit saturating addition/overflow");pass("error_bits_add_saturates");
  a.reset();@(negedge clk);a.dut.core.framing_errors=32'hffffffff;rxbyte(8'ha5,0);snap_read(32,v);a.rd(6,s);ck(v==32'hffffffff&&s[6],"framing saturation");pass("framing_saturates");
  a.reset();rxbyte(8'h12,1);@(negedge clk);a.dut.core.overruns=32'hffffffff;rxbyte(8'h34,1);snap_read(40,v);a.rd(6,s);ck(v==32'hffffffff&&s[6],"overrun saturation");pass("overrun_saturates");
  a.reset();@(negedge clk);a.dut.core.checked_bytes=32'h12345678;a.dut.core.error_bytes=32'h89abcdef;a.dut.core.error_bits=32'hfedcba98;a.dut.core.framing_errors=32'h13579bdf;a.dut.core.overruns=32'h2468ace0;a.wr(3,16);@(negedge clk);a.dut.core.checked_bytes=0;a.dut.core.error_bytes=0;a.dut.core.error_bits=0;a.dut.core.framing_errors=0;a.dut.core.overruns=0;
  a.rd32(16,v);ck(v==32'h12345678,"snapshot all byte lanes");a.rd32(20,v);ck(v==32'h91a2b3c0,"snapshot derived bits");a.rd32(24,v);ck(v==32'h89abcdef,"snapshot errors");a.rd32(28,v);ck(v==32'hfedcba98,"snapshot error bits");a.rd32(32,v);ck(v==32'h13579bdf,"snapshot framing");a.rd32(40,v);ck(v==32'h2468ace0,"snapshot overrun");pass("snapshot_full_width_coherent");
  $display("ALL_PASS tests=%0d",tests);$finish;
 end
endmodule
`endif
`default_nettype wire
