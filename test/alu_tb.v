`timescale 1ns/1ps

module alu_tb();
reg [7:0] a;
reg [7:0] b;
reg clk;
reg [1:0] sel;

wire [7:0] out;

alu al(.a(a), .b(b), .clk(clk), .sel(sel), .out(out));


initial begin
	clk = 0;
	forever #5 clk=~clk;
end

initial begin
	$dumpfile("alu.vcd");
	$dumpvars(0, al);
end


integer i, j, k;
initial begin
	for(i =0; i < 256; i = i + 1) begin
		for(j =0; j < 256; j = j + 1) begin
			for(k =0; k < 4; k = k + 1) begin
				a = i;
				b = j;
				sel = k;
				#50;
			end 
		end 
	end
end

endmodule
