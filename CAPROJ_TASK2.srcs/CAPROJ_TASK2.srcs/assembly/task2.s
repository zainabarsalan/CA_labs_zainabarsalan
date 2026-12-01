.text
.globl main
main:
    addi sp, x0, 1024
    lui s1, 0x10000
    addi s0, x0, 42
    addi a0, x0, -8
    addi a1, x0, 2
    jal ra, analyze
    addi t0, x0, 42
    bne s0, t0, fail
    addi t0, x0, 1024
    bne sp, t0, fail
    addi t0, x0, -3
    bne a0, t0, fail
    andi a0, a0, 255
    or a0, a0, a2
    sw a0, 0(s1)
halt:
    jal x0, halt
fail:
    addi t0, x0, 255
    sw t0, 0(s1)
    jal x0, halt
analyze:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    addi s0, x0, 1
    addi a2, x0, 0
    slt t0, a0, a1
    bne t0, s0, fail
    slt t0, a1, a0
    bne t0, x0, fail
    ori a2, a2, 256
    sltu t0, a1, a0
    bne t0, s0, fail
    sltu t0, a0, a1
    bne t0, x0, fail
    ori a2, a2, 512
    sra t0, a0, s0
    addi t1, x0, -4
    bne t0, t1, fail
    sra t0, a1, s0
    bne t0, s0, fail
    ori a2, a2, 1024
    add a0, a0, a1
    sra a0, a0, s0
    lw s0, 8(sp)
    lw ra, 12(sp)
    addi sp, sp, 16
    jalr x0, ra, 0
