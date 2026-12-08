module alu(input [7:0]a, input [7:0] b, input clk,input [1:0] sel , output [7:0] out);
	reg [7:0] result;
	assign out = result;
	always @(posedge clk) begin
		case (sel)
			2'b00: begin
				result <= a + b;
			end
			2'b01: begin
				result <= a - b;
			end
			2'b10: begin
				result <= a & b;
			end
			2'b11: begin
				result <= a ^ b;
			end
			default: begin
			end
		endcase
	end

endmodule
