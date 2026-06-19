.section .text.init
.global _start

_start:
    la t0,mtrap_handler
    csrw mtvec,t0

    la t0,_stack_top
    mv sp,t0

    la t0,ucode
    csrw mepc,t0

    li t1,3
    slli t1,t1,11
    li t2,1
    slli t2,t2,7
    li t3,1
    slli t3,t3,3
    or t1,t1,t2
    or t1,t1,t3
    not t1,t1
    csrr t0,mstatus
    and t0,t0,t1
    csrw mstatus,t0

    mret

.section .text
.align 4
mtrap_handler:

    addi sp,sp,-16
    sw t1,0(sp)
    sw t0,8(sp)

    csrr t0,mcause

    li t1,2
    beq t1,t0,illegal

    li t1,3
    beq t1,t0,break

    li t1,4
    beq t1,t0,address_misaligned

    li t1,5
    beq t1,t0,load_access_fault

    li t1,8
    beq t1,t0,Ecall

    j end

    illegal:
        csrr s9,mtval
        csrr t1,mepc
        addi t1,t1,4
        csrw mepc,t1
        j end

    break:
        li a0,0xFEED
        csrr t1,mepc
        addi t1,t1,4
        csrw mepc,t1
        j end

    address_misaligned:
        csrr s10,mtval
        csrr t1,mepc
        addi t1,t1,4
        csrw mepc,t1
        j end

    load_access_fault:
        csrr s11,mtval
        csrr t1,mepc
        addi t1,t1,4
        csrw mepc,t1
        j end

    Ecall:
        li a0,0xBEEF
        csrr t1,mepc
        addi t1,t1,4
        csrw mepc,t1
        j end

    end:
        lw t1,0(sp)
        lw t0,8(sp)
        addi sp,sp,16
        mret

ucode:
    .word 0x00000000
    ebreak
    li t0, 8000001
    ld t0, 0(t0)
    li t0, 0x0
    ld t1, 0(t0)
    ecall
    li t1,0

.section .bss
.align 16
_stack_low:
.space 4096
_stack_top: