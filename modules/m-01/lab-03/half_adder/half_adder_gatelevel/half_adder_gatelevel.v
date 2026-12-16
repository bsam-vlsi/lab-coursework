// Half Adder - Gate level modeling
`timescale 1ns/1ps

module half_adder_gatelevel(
input a, 	// first inupt bit
input b,	// second input bit
output sum,	// sum output
output carry);	// carry output


// Primitive gate instantiation
xor u1(sum, a, b);	// sum = a XOR b
and u2(carry, a, b);	// carry = a AND b

endmodule
