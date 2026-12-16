// Testbench for 2 and 3 stage synchronizer using flip-flps

module sync_tb;
 reg clk;
 reg async_in = 0;
 wire sync_out2, sync_out3;

 // clock generation
 initial clk = 0;
 always #5 clk = ~clk;
 // Instantiate 2-stage synchronizer
 sync2_stage u_sync2(
	 .clk(clk),
	 .async_in(async_in),
 	 .sync_out(sync_out2));

  // Instantiate 3-stage synchronizer
 sync3_stage u_sync3(
	 .clk(clk),
	 .async_in(async_in),
 	 .sync_out(sync_out3));

 // Monitor outputs
 initial begin
	$monitor("Time=%0t | async_in=%b | sync_out2=%b | sync_out3=%b", $time, async_in, sync_out2, sync_out3);
 end
 initial begin
 	$dumpfile("dump.vcd");
	$dumpvars(0, sync_tb);
	// Toggle async_in at non-clock intervals
	#7 	async_in = 1;
	#13	async_in = 0;
	#8	async_in = 1;
	#12	async_in = 0;
	#50	$finish;
 end


endmodule
