.data
A:.word 14
B:.word 10
o1:.word 0
o2:.word 0
o3:.word 0
o4:.word 0
o5:.word 0

.text
.global main

main:

lw t1,A
lw t2,B
la t0,o1
add t3,t1,t2
sw t3,0(t0)
sub t3,t1,t2
la t0,o2
sw t3,0(t0)
la t0,o4
or t3,t1,t2
sw t3,0(t0)
not t1,t1
xor t3,t1,t2
la t0,o5
sw t3,0(t0)
not t2,t2
la t0,o3
or t3,t1,t2
not t3,t3
sw t3,0(t0)

li a7,93
ecall
