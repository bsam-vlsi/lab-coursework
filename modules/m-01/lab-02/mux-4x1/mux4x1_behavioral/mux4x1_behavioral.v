// 4x1 Multiplexer - Behavioral modeling
`timescale 1ns/1ps

module mux4x1_behavioral(
input [3:0] in,
input [1:0] sel,
output reg out
);

always @(*) begin	// Combinational logic block
 case (sel)
	 2'b00: out = in[0];	// select input 0
	 2'b01: out = in[1];	// select input 1
	 2'b10: out = in[2];	// select input 2
	 2'b11: out = in[3];	// select input 3
	 
	 default: out = 1'bx;	// undefined case
 endcase
end

endmodule

