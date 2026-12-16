// Description: Three flip flop stages to sychronize async input

module sync3_stage (
 input wire clk,
 input wire async_in,
 output reg sync_out
);

 reg sync_ff1, sync_ff2;

 always @(posedge clk) begin
  sync_ff1 <= async_in;	 	// First stage
  sync_ff2 <= sync_ff1;	 	// second stage
  sync_out <= sync_ff2; 	// Third stage
 end
endmodule
