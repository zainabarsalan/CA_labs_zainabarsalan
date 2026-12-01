`timescale 1ns / 1ps
// Word-addressed 512 x 32-bit RAM. Combinational read; clocked write.
module DataMemory(input clk,rst,input [31:0] address,writedata,input memwrite,
 output [31:0] readdata);
 reg [31:0] mem [0:511];
 // Byte address translated to word index; only low 11 address bits are decoded.
 wire [8:0] word_index=address[10:2];
 assign readdata=mem[word_index];
 always @(posedge clk) if(!rst && memwrite) mem[word_index]<=writedata;
endmodule
