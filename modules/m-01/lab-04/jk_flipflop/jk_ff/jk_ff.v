// JK Flipflop 

`timescale 1ns/1ps

module jk_ff(
 input preset,	// asynchronous reset (active high)
 input clk,
 input j,
 input k,
 output reg q,
 output qn
 );
 assign qn = ~q;
 always @(posedge clk or posedge preset) begin
  if (preset)
	  q <= 1'b1;		//reset
  else begin
  	 case ({j,k})
		2'b00: q<=q;	// hold
		2'b01: q<=1'b0; // reset
		2'b10: q<=1'b1; // set
		2'b11: q<=~q;	// toggle
	 endcase
  	end
 end
endmodule
