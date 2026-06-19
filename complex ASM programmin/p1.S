.data
arr:.word 5,2,9,1,3,6
n:.word 6

.text
.global main

main:

la t0,arr
lw t1,n
addi t1,t1,-1
li t2,0

loop1:
    beq t1,t2,end
    mv t3,t1
    sub t3,t3,t2
    li t4,0
loop2:
    beq t4,t3,end1
    addi t5,t4,1
    slli a1,t4,2
    slli a2,t5,2
    add a1,t0,a1
    add a2,t0,a2
    lw a3,0(a1)
    lw a4,0(a2)
    blt a4,a3,swap
back:
    addi t4,t4,1
    j loop2
swap:
    mv t6,a3
    mv a3,a4
    mv a4,t6
    sw a3,0(a1)
    sw a4,0(a2)
    j back
end1:
    addi t2,t2,1
    j loop1

end:
    li a7,93
    ecall
