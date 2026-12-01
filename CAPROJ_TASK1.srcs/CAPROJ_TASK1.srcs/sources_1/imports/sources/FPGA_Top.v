`timescale 1ns / 1ps
module FPGA_Top #(parameter HALF_COUNT=50, parameter STABLE_CYCLES=10000)(
 input clk,rst,input [15:0] switches,output [15:0] leds);
wire divided_clk, slow_clk;
clock_divider #(.HALF_COUNT(HALF_COUNT)) divider(.clk_in(clk),.rst(1'b0),.clk_out(divided_clk));
// Use dedicated global clock routing for the processor.
BUFG cpu_clock_buffer(.I(divided_clk),.O(slow_clk));
(* ASYNC_REG = "TRUE" *) reg [1:0] reset_sync=2'b11;
always @(posedge slow_clk or posedge rst)
 if(rst) reset_sync<=2'b11; else reset_sync<={reset_sync[0],1'b0};
// Hold reset until the button has been released continuously for 10 ms.
reg [31:0] reset_count=0;
reg cpu_rst=1;
always @(posedge slow_clk or posedge reset_sync[1]) begin
 if(reset_sync[1]) begin reset_count<=0; cpu_rst<=1; end
 else if(reset_count<STABLE_CYCLES) begin reset_count<=reset_count+1; cpu_rst<=1; end
 else cpu_rst<=0;
end
(* ASYNC_REG = "TRUE" *) reg [15:0] sw_meta=0,sw_sync=0;
reg [15:0] candidate=0,sw_stable=0;
reg [31:0] stable_count=0;
always @(posedge slow_clk) begin
 sw_meta<=switches; sw_sync<=sw_meta;
 if(sw_sync!=candidate) begin candidate<=sw_sync; stable_count<=0; end
 else if(stable_count<STABLE_CYCLES) stable_count<=stable_count+1;
 else sw_stable<=candidate;
end
TopLevelProcessor processor(.clk(slow_clk),.rst(cpu_rst),.switches(sw_stable),.leds(leds),.PC_out(),.instruction_out());
endmodule
