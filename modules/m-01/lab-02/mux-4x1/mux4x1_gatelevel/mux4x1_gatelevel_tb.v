// Testbench for 4x1 Multiplexer - Gate level modelling
`timescale 1ns/1ps

module mux4x1_gatelevel_tb;
reg [3:0] in;
reg [1:0] sel;
wire out;

// Instantiate the Unit Under Test (UUT)
mux4x1_gatelevel uut(.in(in), .sel(sel), .out(out));

initial begin
$display("Gate Level MUX-4x1 Test");
$display("SEL | IN | out");
$display("-------------------------------");
in = 4'b1101;
sel = 2'b00; #10; $display("%b | %b | %b",sel, in, out);
sel = 2'b01; #10; $display("%b | %b | %b",sel, in, out);
sel = 2'b10; #10; $display("%b | %b | %b",sel, in, out);
sel = 2'b11; #10; $display("%b | %b | %b",sel, in, out);
$finish;
end

initial begin
$dumpfile("mux4x1_gatelevel.vcd");
$dumpvars(0, mux4x1_gatelevel_tb);
end


endmodule
