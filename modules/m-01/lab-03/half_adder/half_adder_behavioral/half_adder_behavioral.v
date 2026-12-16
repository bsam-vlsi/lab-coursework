// Half Adder - behavioral modeling
`timescale 1ns/1ps

module half_adder_behavioral(
input a, 		// first inupt bit
input b,		// second input bit
output reg sum,		// sum output
output reg carry);	// carry output

// Combinational logic block triggered on changes to a or b

 always @(a or b) begin
	 sum = a ^ b;	// XOR for sum
	 carry = a & b; // AND for carry
 end

endmodule
