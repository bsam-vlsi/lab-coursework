// Testbench for Half Adder - Gate level modeling
`timescale 1ns/1ps

module half_adder_gatelevel_tb;
reg a; reg b; wire sum; wire carry;
// Initiate Unit Under Test (UUT)
half_adder_gatelevel uut(.a(a), .b(b), .sum(sum), .carry(carry));

initial begin
 $display("Gate level half adder test");
 $display("A B | Sum Carry");
 $display("---------------");
 $display("");
 a=0; b=0; #10; $display("%b %b | %b %b",a,b,sum,carry);
 a=0; b=1; #10; $display("%b %b | %b %b",a,b,sum,carry);
 a=1; b=0; #10; $display("%b %b | %b %b",a,b,sum,carry);
 a=1; b=1; #10; $display("%b %b | %b %b",a,b,sum,carry);
 $finish;
end

// Dump data for waveforms
initial begin
 $dumpfile("half_adder_gatelevel.vcd");
 $dumpvars(0, half_adder_gatelevel_tb);
end

endmodule 
