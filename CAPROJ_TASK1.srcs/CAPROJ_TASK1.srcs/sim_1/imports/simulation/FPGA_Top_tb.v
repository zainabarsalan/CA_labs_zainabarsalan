`timescale 1ns / 1ps
module FPGA_Top_tb;
reg clk=0,rst=0; reg [15:0] switches=0; wire [15:0] leds;
// Accelerated divider only: same processor instruction counts, 25x faster board simulation.
FPGA_Top #(.HALF_COUNT(2),.STABLE_CYCLES(8)) dut(.clk(clk),.rst(rst),.switches(switches),.leds(leds));
always #5 clk=~clk;
task hold_value(input [15:0] v,input integer cycles);
 integer i; begin for(i=0;i<cycles;i=i+1) begin @(negedge dut.slow_clk); if(leds!==v) $fatal(1,"Expected %d got %h",v,leds); end end
endtask
task countdown(input integer start);
 integer n,i; begin
 for(n=start;n>=0;n=n-1) begin
 i=0; while(leds!==n[15:0] && i<510000) begin @(negedge dut.slow_clk); i=i+1; end
 if(leds!==n[15:0]) $fatal(1,"Missing countdown value %d",n);
 if(n>0) hold_value(n,490000);
 end
 hold_value(0,1100000);
 end
endtask
always @(negedge dut.slow_clk) if(!dut.cpu_rst && (leds>7 || (^leds===1'bx))) $fatal(1,"Invalid LED %h",leds);
initial begin
 #13 rst=1; switches=5; #211 rst=0; countdown(5);
 switches=0; hold_value(0,100); switches=3; countdown(3);
 switches=0; hold_value(0,100); switches=7;
 wait(leds==7); #12345 rst=1; switches=0; #1000; if(leds!==0) $fatal(1,"Reset failed");
 rst=0; hold_value(0,100); switches=3; countdown(3);
 $display("PASS: FPGA wrapper, restart, reset, zero hold"); $finish;
end
initial begin #400000000; $fatal(1,"Timeout"); end
endmodule
