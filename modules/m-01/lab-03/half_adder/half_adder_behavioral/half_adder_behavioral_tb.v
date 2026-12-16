// Testbench for Half Adder - behavioral modeling
`timescale 1ns/1ps

module half_adder_behavioral_tb;
reg a; reg b; wire sum; wire carry;
// Initiate Unit Under Test (UUT)
half_adder_behavioral uut(.a(a), .b(b), .sum(sum), .carry(carry));

initial begin
 $display("Behavioral half adder test");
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
 $dumpfile("half_adder_behavioral.vcd");
 $dumpvars(0, half_adder_behavioral_tb);
end

endmodule 
