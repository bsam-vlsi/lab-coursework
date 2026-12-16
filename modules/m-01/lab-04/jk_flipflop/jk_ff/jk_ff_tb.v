// Testbench for simulating JK FlipFlop
`timescale 1ns/1ps

module jk_ff_tb;
reg preset;	// Asynchonous reset (active high)
reg clk;
reg j, k;
wire q, qn;
//DUT instantiation
jk_ff uut(
 .preset(preset),.clk(clk), .j(j), .k(k), 
 .q(q), .qn(qn)
);

// clock generation: 10 ns period
always #5 clk = ~clk;
// Monitor the input and output
 initial begin
  $monitor("%0t | preset=%b | j=%b | k=%b | q=%b | qn=%b", $time, preset, j, k, q, qn);
 end

 initial begin
  // initial values
  clk = 0;
  preset = 1;		// Assert async reset
  j = 0; k = 0;
  // hold reset for a while
  #7;			// Not aligned with clock edge
  preset = 0;		//

  // Apply JK combinations
  #10 j=0; k=0;	// hold
  #10 j=0; k=1;	// reset
  #10 j=1; k=0;	// set
  #10 j=1; k=1;	// toggle
  #10 j=1; k=1;	// toggle again

  // Assert async reset in middle of clock

  #3 preset = 1;
  #4 preset = 0;
  #20 $finish;
 end
 // Dump data
 initial begin
  $dumpfile("jk_ff_async.vcd");
  $dumpvars(0, jk_ff_tb);
 end

endmodule
