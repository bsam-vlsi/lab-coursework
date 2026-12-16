// Testbench: 4bit ripple up counter simulation

module ripple_up_counter_4bit_tb;
 reg clk;
 reg reset;
 wire [3:0] q;
 // 4-bit ripple up counter instantiation
 ripple_up_counter_4bit uut(
	 .clk(clk),
	 .reset(reset),
	 .q(q) 		
 );

 // Clock generation
 always #5 clk = ~clk;	// 10 time unit clock period
 initial begin
  clk = 0;
  reset = 1;
  
  // display signals 
  $display("Time\treset\tq");
  $monitor("%0dns\t%b\t%b",$time, reset, q);
  
  // apply reset
  #10 
  reset = 0; 
  #200;
  $finish;
 end
 // dump data for waveforms
 initial begin
  $dumpfile("ripple_up_counter_4bit.vcd");
  $dumpvars();
 end
endmodule
