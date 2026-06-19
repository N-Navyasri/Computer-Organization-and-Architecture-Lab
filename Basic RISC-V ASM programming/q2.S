.data
arr:.word 10,10,10,10,10
size:.word 5

.text
.global main

main:

la t0,arr
lw t1,size
li t2,0
li t4,1
li t5,0

loop:
    beq t5,t1,end
    beq t5,t2,a
    lw t3,0(t0)
    addi t3,t3,-1
    sw t3,0(t0)
    addi t4,t4,2

c:
    addi t5,t5,1
    addi t0,t0,4
    j loop
a:
    lw t3,0(t0)
    addi t3,t3,1
    sw t3,0(t0)
    addi t2,t2,2
    j c

end:
    li a7,93
    ecall
