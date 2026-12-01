`timescale 1ns / 1ps
module instructionMemory #(parameter OPERAND_LENGTH=31)(input [OPERAND_LENGTH:0] instAddress, output reg [31:0] instruction);
always @(*) begin
    case (instAddress)
        32'h00000000: instruction = 32'h40000113; // addi sp, x0, 1024
        32'h00000004: instruction = 32'h100004B7; // lui s1, 0x10000
        32'h00000008: instruction = 32'h02A00413; // addi s0, x0, 42
        32'h0000000C: instruction = 32'hFF800513; // addi a0, x0, -8
        32'h00000010: instruction = 32'h00200593; // addi a1, x0, 2
        32'h00000014: instruction = 32'h038000EF; // jal ra, analyze
        32'h00000018: instruction = 32'h02A00293; // addi t0, x0, 42
        32'h0000001C: instruction = 32'h02541263; // bne s0, t0, fail
        32'h00000020: instruction = 32'h40000293; // addi t0, x0, 1024
        32'h00000024: instruction = 32'h00511E63; // bne sp, t0, fail
        32'h00000028: instruction = 32'hFFD00293; // addi t0, x0, -3
        32'h0000002C: instruction = 32'h00551A63; // bne a0, t0, fail
        32'h00000030: instruction = 32'h0FF57513; // andi a0, a0, 255
        32'h00000034: instruction = 32'h00C56533; // or a0, a0, a2
        32'h00000038: instruction = 32'h00A4A023; // sw a0, 0(s1)
        32'h0000003C: instruction = 32'h0000006F; // jal x0, halt
        32'h00000040: instruction = 32'h0FF00293; // addi t0, x0, 255
        32'h00000044: instruction = 32'h0054A023; // sw t0, 0(s1)
        32'h00000048: instruction = 32'hFF5FF06F; // jal x0, halt
        32'h0000004C: instruction = 32'hFF010113; // addi sp, sp, -16
        32'h00000050: instruction = 32'h00112623; // sw ra, 12(sp)
        32'h00000054: instruction = 32'h00812423; // sw s0, 8(sp)
        32'h00000058: instruction = 32'h00100413; // addi s0, x0, 1
        32'h0000005C: instruction = 32'h00000613; // addi a2, x0, 0
        32'h00000060: instruction = 32'h00B522B3; // slt t0, a0, a1
        32'h00000064: instruction = 32'hFC829EE3; // bne t0, s0, fail
        32'h00000068: instruction = 32'h00A5A2B3; // slt t0, a1, a0
        32'h0000006C: instruction = 32'hFC029AE3; // bne t0, x0, fail
        32'h00000070: instruction = 32'h10066613; // ori a2, a2, 256
        32'h00000074: instruction = 32'h00A5B2B3; // sltu t0, a1, a0
        32'h00000078: instruction = 32'hFC8294E3; // bne t0, s0, fail
        32'h0000007C: instruction = 32'h00B532B3; // sltu t0, a0, a1
        32'h00000080: instruction = 32'hFC0290E3; // bne t0, x0, fail
        32'h00000084: instruction = 32'h20066613; // ori a2, a2, 512
        32'h00000088: instruction = 32'h408552B3; // sra t0, a0, s0
        32'h0000008C: instruction = 32'hFFC00313; // addi t1, x0, -4
        32'h00000090: instruction = 32'hFA6298E3; // bne t0, t1, fail
        32'h00000094: instruction = 32'h4085D2B3; // sra t0, a1, s0
        32'h00000098: instruction = 32'hFA8294E3; // bne t0, s0, fail
        32'h0000009C: instruction = 32'h40066613; // ori a2, a2, 1024
        32'h000000A0: instruction = 32'h00B50533; // add a0, a0, a1
        32'h000000A4: instruction = 32'h40855533; // sra a0, a0, s0
        32'h000000A8: instruction = 32'h00812403; // lw s0, 8(sp)
        32'h000000AC: instruction = 32'h00C12083; // lw ra, 12(sp)
        32'h000000B0: instruction = 32'h01010113; // addi sp, sp, 16
        32'h000000B4: instruction = 32'h00008067; // jalr x0, ra, 0
        default: instruction = 32'h0000006F; // halt
    endcase
end
endmodule
