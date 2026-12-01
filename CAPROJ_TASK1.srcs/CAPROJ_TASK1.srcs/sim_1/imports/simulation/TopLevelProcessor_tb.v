`timescale 1ns / 1ps
module TopLevelProcessor_tb;
reg clk=0,rst=0;
reg [15:0] switches=0;
wire [15:0] leds;
wire [31:0] PC_out,instruction_out;
TopLevelProcessor uut(.clk(clk),.rst(rst),.switches(switches),.leds(leds),.PC_out(PC_out),.instruction_out(instruction_out));
always #500 clk=~clk;
task expect_led(input [15:0] value);
 begin
 if(leds !== value) $fatal(1,"Expected %d, got %d",value,leds);
 end
endtask
integer n;
// Detect underflow or any unexpected large LED value throughout the test.
always @(negedge clk) begin
 if (!rst && ($time > 10000) && (leds > 16'd7))
   $fatal(1,"Unexpected LED value: %h",leds);
end
task stay_zero(input integer cycles);
 begin
  repeat(cycles) begin @(negedge clk); expect_led(0); end
 end
endtask
initial begin
 #1 rst=1; #2200 rst=0; #100000; expect_led(0);
 switches=5; #100000; expect_led(5);
 for(n=4;n>=0;n=n-1) begin #502300000; expect_led(n); end
 stay_zero(1100000);
 switches=0; stay_zero(1000); switches=3; #100000; expect_led(3);
 for(n=2;n>=0;n=n-1) begin #502300000; expect_led(n); end
 stay_zero(1100000);
 switches=0; stay_zero(1000); switches=7; #100000; expect_led(7);
 #200000000; switches=0; rst=1; #2000; expect_led(0); rst=0; #100000; expect_led(0);
 $display("PASS: Task 1 countdown and reset"); $finish;
end
endmodule
