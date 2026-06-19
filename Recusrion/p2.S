.data
N:.word 4
buffer:.space 21
newline:.byte 10

.text
.global main

printParens:
    addi sp,sp,-24
    sw a0,0(sp)
    sw a1,4(sp)
    sw a2,8(sp)
    sd ra,16(sp)
    beq a0,x0,checkClose

continue:
    blt x0,a0,open_greater

check:
    blt a0,a1,close_greater

end1:
    ld ra,16(sp)
    addi sp,sp,24
    ret

close_greater:
    la t0,buffer
    add t0,t0,a2
    li t1,41
    sb t1,0(t0)
    addi a1,a1,-1
    addi a2,a2,1
    jal ra,printParens
    j end1

open_greater:
    la t0,buffer
    add t0,t0,a2
    li t1,40
    sb t1,0(t0)
    addi a0,a0,-1
    addi a2,a2,1
    jal ra,printParens
    lw a0,0(sp)
    lw a1,4(sp)
    lw a2,8(sp)
    j check

checkClose:
    bne a1,x0,continue
    la t0,buffer
    add t0,t0,a2
    sb x0,0(t0)
    li a0,1
    la a1,buffer
    mv a2,a2
    li a7,64
    ecall
    li a0, 1
    la a1, newline
    li a2, 1
    li a7, 64
    ecall
    ld ra,16(sp)
    addi sp,sp,24
    ret

main:
    la t0,N
    lw t0,0(t0)
    mv a0,t0
    mv a1,t0
    mv a2,x0
    jal ra,printParens

end:
    li a7,93
    ecall
