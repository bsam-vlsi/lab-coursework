// Half Adder - dataflow modeling
`timescale 1ns/1ps

module half_adder_dataflow(
input a, 	// first inupt bit
input b,	// second input bit
output sum,	// sum output
output carry);	// carry output


assign sum = a ^ b;	// XOR operation for sum
assign carry = a & b;	// AND operation for carry
endmodule
