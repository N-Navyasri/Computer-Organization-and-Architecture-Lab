.section .text
.global main

main:
la t0,mtrap_handler
csrw mtvec,t0
la t0,strap_handler
csrw stvec,t0
la t0,ucode
csrw mepc,t0
csrr t0,mstatus
and t0,t0,t1
csrw mstatus,t0
li t0,0x00000100
csrs medeleg,t0
mret

.align 4
mtrap_handler:
mul a1,a1,a2
li a0,0
la t0,strap_handler
csrw mepc,t0
mret

scode:
la t0,ucode1
csrw sepc,t0
sret

.align 4
strap_handler:
beq a0,x0,scode
ecall

ucode:
li a1,1
li a2,2
li a0,0
li t1,3
slli t1,t1,11
li t2,1
slli t2,t2,7
li t3,1
slli t3,t3,3
or t1,t1,t2
or t1,t1,t3
not t1,t1
ecall

ucode1:
add a1,a1,a2
li a0,1
ecall