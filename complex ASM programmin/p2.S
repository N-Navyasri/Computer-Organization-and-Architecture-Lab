.data
A:
.word 1,2,3
.word 4,5,6
.word 7,8,9
B:
.word 2,4,6
.word 8,10,12
.word 14,16,18
C:
.word 0,0,0
.word 0,0,0
.word 0,0,0
n:.word 3

.text
.global main

main:
    la a0,A
    la a1,B
    la a2,C
    lw t0,n
    li t1,0
loop1:
    beq t1,t0,end
    li t2,0
loop2:
    beq t2,t0,end1
    li t3,0
    li a3,0
loop3:
    beq t3,t0,end2
    mul t4,t1,t0
    add t4,t4,t3
    slli t4,t4,2
    add t4,t4,a0
    lw t4,0(t4)
    mul t5,t3,t0
    add t5,t5,t2
    slli t5,t5,2
    add t5,t5,a1
    lw t5,0(t5)
    mul t4,t5,t4
    add a3,a3,t4
    addi t3,t3,1
    j loop3
end2:
    mul t6,t1,t0
    add t6,t6,t2
    slli t6,t6,2
    add t6,t6,a2
    sw a3,0(t6)
    addi t2,t2,1
    j loop2
end1:
    addi t1,t1,1
    j loop1
end:
    li a7,93
    ecall

