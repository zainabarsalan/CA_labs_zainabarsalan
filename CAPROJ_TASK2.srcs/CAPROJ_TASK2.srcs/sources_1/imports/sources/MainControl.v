`timescale 1ns / 1ps
module MainControl(input [6:0] opcode, output reg RegWrite, output reg [1:0] ALUOp,
 output reg MemRead, MemWrite, ALUSrc, MemtoReg, Branch, Jump, Jalr);
always @(*) begin
 RegWrite=0; ALUOp=0; MemRead=0; MemWrite=0; ALUSrc=0;
 MemtoReg=0; Branch=0; Jump=0; Jalr=0;
 case(opcode)
 7'b0110011: begin RegWrite=1; ALUOp=2'b10; end // R
 7'b0010011: begin RegWrite=1; ALUOp=2'b11; ALUSrc=1; end // I
 7'b0000011: begin RegWrite=1; MemRead=1; MemtoReg=1; ALUSrc=1; end // LW
 7'b0100011: begin MemWrite=1; ALUSrc=1; end // SW
 7'b1100011: begin Branch=1; ALUOp=2'b01; end // BEQ/BNE
 7'b0110111: begin RegWrite=1; end // LUI (special writeback)
 7'b1101111: begin RegWrite=1; Jump=1; end // JAL
 7'b1100111: begin RegWrite=1; Jalr=1; ALUSrc=1; end // JALR
 default: begin end
 endcase
end
endmodule
