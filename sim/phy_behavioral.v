// SPDX-License-Identifier: Apache-2.0
// DIGITAL-ONLY shared-pair boundary: no voltage, gain, noise, PDK, pad or PEX claim.
// There is no direct digital TX-to-RX bypass; receive always observes busp/busn.
`timescale 1ns/1ps
`default_nettype none
module gf180_diff_phy(input wire din,boost,tx_en,output wire dout,
 inout wire busp,busn,VDPWR,VGND);
 reg delayed_tx;
 initial delayed_tx=1;
 always @(din or boost) begin
  if(boost) delayed_tx<=#20 din;else delayed_tx<=#40 din;
 end
 assign busp=tx_en ? delayed_tx : 1'bz;
 assign busn=tx_en ? ~delayed_tx : 1'bz;
 // Release/invalid pairs resolve idle in this abstract model. Actual analog
 // bias, release time, contention and bus loading require transistor checks.
 assign #20 dout=(busp===1'b0 && busn===1'b1)?1'b0:1'b1;
 wire unused=&{1'b0,VDPWR,VGND};
endmodule
`default_nettype wire
