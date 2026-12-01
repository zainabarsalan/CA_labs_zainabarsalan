`timescale 1ns / 1ps
module instructionMemory #(parameter OPERAND_LENGTH=31)(input [OPERAND_LENGTH:0] instAddress, output reg [31:0] instruction);
always @(*) begin
 case(instAddress)
  32'd0: instruction = 32'h40000113;
  32'd4: instruction = 32'h100004B7;
  32'd8: instruction = 32'h10048913;
  32'd12: instruction = 32'h0004A023;
  32'd16: instruction = 32'h00092283;
  32'd20: instruction = 32'hFE028EE3;
  32'd24: instruction = 32'h00028513;
  32'd28: instruction = 32'h010000EF;
  32'd32: instruction = 32'h00092283;
  32'd36: instruction = 32'hFE029EE3;
  32'd40: instruction = 32'hFE9FF06F;
  32'd44: instruction = 32'hFF010113;
  32'd48: instruction = 32'h00112623;
  32'd52: instruction = 32'h00812423;
  32'd56: instruction = 32'h00050413;
  32'd60: instruction = 32'h0084A023;
  32'd64: instruction = 32'h00040863;
  32'd68: instruction = 32'h040000EF; // jal ra, delay (132)
  32'd72: instruction = 32'h0180006F; // jal x0, guard (96)
  32'd76: instruction = 32'hFF1FF06F;
  32'd80: instruction = 32'h00812403;
  32'd84: instruction = 32'h00C12083;
  32'd88: instruction = 32'h01010113;
  32'd92: instruction = 32'h00008067;
  32'd96: instruction = 32'hFE0408E3; // beq s0,x0,done (80)
  32'd100: instruction = 32'hFFF40413; // decrement
  32'd132: instruction = 32'h3FF00313;
  32'd136: instruction = 32'h0F400393;
  32'd140: instruction = 32'hFFF38393;
  32'd144: instruction = 32'hFE039EE3;
  32'd148: instruction = 32'hFFF30313;
  32'd152: instruction = 32'hFE0318E3;
  32'd156: instruction = 32'h00008067;
  32'd104: instruction = 32'hFD5FF06F; // jal x0, display (60)
  default: instruction = 32'h0000006F;
 endcase
end
endmodule
