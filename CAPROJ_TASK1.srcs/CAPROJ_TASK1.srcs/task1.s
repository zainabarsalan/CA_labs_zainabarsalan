# RV32I, byte addresses match instructionMemory.v
.text
main:
 addi sp,x0,1024
 lui s1,0x10000
 addi s2,s1,256
 sw x0,0(s1)
wait_input:
 lw t0,0(s2)
 beq t0,x0,wait_input
 addi a0,t0,0
 jal ra,countdown
wait_release:
 lw t0,0(s2)
 bne t0,x0,wait_release
 jal x0,wait_input
countdown:
 addi sp,sp,-16
 sw ra,12(sp)
 sw s0,8(sp)
 addi s0,a0,0
display:
 sw s0,0(s1)
 beq s0,x0,done
 jal ra,delay
 jal x0,guard
 jal x0,display # unused slot
done:
 lw s0,8(sp)
 lw ra,12(sp)
 addi sp,sp,16
 jalr x0,ra,0
guard:
 beq s0,x0,done
 addi s0,s0,-1
 jal x0,display
 .word 0x0000006f # unused slots 108..128
 .word 0x0000006f
 .word 0x0000006f
 .word 0x0000006f
 .word 0x0000006f
 .word 0x0000006f
delay:
 addi t1,x0,1023
outer:
 addi t2,x0,244
inner:
 addi t2,t2,-1
 bne t2,x0,inner
 addi t1,t1,-1
 bne t1,x0,outer
 jalr x0,ra,0
