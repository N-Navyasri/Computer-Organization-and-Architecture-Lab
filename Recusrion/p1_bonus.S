.data
N:.word 6789
ten:.word 10
result:.word 0

.text
.global main

TailRecursive:

baseCheck:
    la t0,ten
    lw t1,0(t0)
    blt a1,t1,base
    rem t2,a1,t1
    add a0,a0,t2
    div a1,a1,t1
    j baseCheck

base:
    add a0,a1,a0
    ret

main:
    la t0,N
    li a0,0
    lw a1,0(t0)
    jal ra,TailRecursive
    la t0,result
    sw a0,0(t0)

end:
    li a7,93
    ecall
