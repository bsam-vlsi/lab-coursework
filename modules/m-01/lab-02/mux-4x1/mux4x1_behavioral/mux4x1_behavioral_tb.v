// Testbench for 4x1 mux - Behavioral modeling
`timescale 1ns/1ps 	// time unit = 1ns, time precision = 1ps

module mux4x1_behavioral_tb;
 reg [3:0] in;	// 4-bit input vector
 reg [1:0] sel;	// 2-bit selector
 wire out;	// output from the multiplexer
 
 // Instantiate the unit under test (uut)
 mux4x1_behavioral uut(.in(in), .sel(sel), .out(out));

 // Test simulus block
 initial begin
  $display("Behavioral 4x1 MUX Test");
  $display("-----------------------");
  $display("SEL | IN | OUT");
  $display("-----------------------");

  in = 4'b1010;		// Input pattern

  sel = 2'b00; #10; $display("%b | %b | %b", sel, in, out);
  sel = 2'b01; #10; $display("%b | %b | %b", sel, in, out);
  sel = 2'b10; #10; $display("%b | %b | %b", sel, in, out);
  sel = 2'b11; #10; $display("%b | %b | %b", sel, in, out);
  $finish;
 end

 // Dump waveform data for GTKWave
 initial begin
  $dumpfile("mux4x1_behavioral.vcd");
  $dumpvars(0, mux4x1_behavioral_tb);
 end
endmodule
