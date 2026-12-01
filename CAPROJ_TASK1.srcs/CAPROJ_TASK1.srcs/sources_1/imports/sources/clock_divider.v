`timescale 1ns / 1ps
module clock_divider #(parameter HALF_COUNT=50)(input clk_in, rst, output reg clk_out=0);
reg [5:0] count=0;
always @(posedge clk_in) begin
 if(rst) begin count<=0; clk_out<=0; end
 else if(count==HALF_COUNT-1) begin count<=0; clk_out<=~clk_out; end
 else count<=count+1'b1;
end
endmodule
