`timescale 1ns / 1ps
module TopLevelProcessor_tb;
reg clk=0, rst=0;
reg [15:0] switches=0;
wire [15:0] leds;
wire [31:0] PC_out, instruction_out;
TopLevelProcessor uut(.clk(clk),.rst(rst),.switches(switches),.leds(leds),.PC_out(PC_out),.instruction_out(instruction_out));
always #500 clk=~clk;
initial begin
    #1 rst=1;
    #2200 rst=0;
    repeat(100) @(negedge clk);
    if (leds !== 16'h07FD || uut.rf.regs[2] !== 32'd1024 || uut.rf.regs[8] !== 32'd42 || uut.rf.regs[1] !== 32'd24 || PC_out !== 32'd60) begin
        $display("FAIL: LED=%h SP=%h S0=%h RA=%h PC=%h",leds,uut.rf.regs[2],uut.rf.regs[8],uut.rf.regs[1],PC_out);
        $fatal(1,"Task 2 failed");
    end
    $display("PASS: SLT, SLTU, SRA, signed average and stack restoration; LED=%h",leds);
    $finish;
end
endmodule
