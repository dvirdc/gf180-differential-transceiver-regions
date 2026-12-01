// SPDX-License-Identifier: Apache-2.0
`timescale 1ns/1ps
`default_nettype none
module diff8_uart_tx(input wire clk, reset_n, tick16, start,
 input wire [7:0] data, output wire serial, output reg busy,
 output wire drive_en);
 reg [8:0] frame; reg [3:0] phase, bit_index;
 // Index13 aligns to tick16;14/15 drive two complete idle bit periods
 // before the start bit. Index0..9 is the complete8N1 frame;10/11 provide
 // two more driven idle bit periods after the complete stop bit.
 // The serial pin is a register output: no busy/index decode can glitch
 // when a frame is launched. The leading idle bit becomes start0 after preguard.
 assign serial = frame[0];
 assign drive_en = reset_n && busy;
 always @(posedge clk or negedge reset_n) begin
  if (!reset_n) begin frame<=9'h1ff; phase<=0; bit_index<=0; busy<=0; end
  else if (start && !busy) begin frame<={data,1'b1}; phase<=0; bit_index<=13; busy<=1; end
  else if (busy && tick16) begin
   if(bit_index==13)begin bit_index<=14;phase<=0;end
   else if (phase==15) begin
    phase<=0;
    if(bit_index==15)begin frame[0]<=1'b0;bit_index<=0;end
    else if(bit_index==11)busy<=0;
    else begin
     if(bit_index<10)frame<={1'b1,frame[8:1]};
     bit_index<=bit_index+1'b1;
    end
   end else phase<=phase+1'b1;
  end
 end
endmodule
`default_nettype wire
