.data
N:.word 6789
ten:.word 10
result:.word 0
low_sp:.dword 0
high_sp:.dword 0

.text
.global main

sum:
    addi sp,sp,-16
    addi a1,a1,16
    sd ra,0(sp)
    la t1,ten
    lw t1,0(t1)
    rem s1,a0,t1
    sw s1,8(sp)
    blt a0,t1,go
    div a0,a0,t1
    jal ra,sum
    lw s1,8(sp)
    add a0,a0,s1
    ld ra,0(sp)
    addi sp,sp,16
    ret

go:
    addi a0,a0,0
    ld ra,0(sp)
    la t0,low_sp
    sd sp,0(t0)
    addi sp,sp,16
    ret

main:
    la t0,N
    lw a0,0(t0)
    mv a1,x0
    la t0,high_sp
    sd sp,0(t0)
    jal ra,sum
    la t0,result
    sw a0,0(t0)

end:
    li a7,93
    ecall
