`timescale 1ns / 1ps
module FPGA_Top(input clk,rst,input [15:0] switches,output [15:0] leds);
wire slow_clk;
clock_divider divider(.clk_in(clk),.rst(rst),.clk_out(slow_clk));
TopLevelProcessor processor(.clk(slow_clk),.rst(rst),.switches(switches),.leds(leds),.PC_out(),.instruction_out());
endmodule
