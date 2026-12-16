// Testbench for 4x1 mux - Dataflow modeling
`timescale 1ns/1ps

module mux4x1_dataflow_tb;
reg [3:0] in;	// 4-bit input vector
reg [1:0] sel;	// 2-bit selectors
wire out;	// mux output

// instantiate the unit under test (uut)

mux4x1_dataflow uut(.in(in), .sel(sel), .out(out));

// Intialize
initial begin
 $display("Dataflow 4x1 MUX test");
 $display("----------------");
 $display("SEL | IN | OUT");
 $display("----------------");
 // set input values
 in = 4'b1010; 	//input can be changed
 // test all select line combinations with added delay
 sel = 2'b00; #10; $display("%b | %b | %b", sel, in, out);
 sel = 2'b01; #10; $display("%b | %b | %b", sel, in, out);
 sel = 2'b10; #10; $display("%b | %b | %b", sel, in, out);
 sel = 2'b11; #10; $display("%b | %b | %b", sel, in, out);
 $finish;

end

initial begin
 $dumpfile("mux4x1_dataflow.vcd");
 $dumpvars(0, mux4x1_datafow_tb);
end

endmodule
