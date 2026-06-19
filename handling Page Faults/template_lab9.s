
.section .text
.global main


main:
    # Prepare jump to super mode
    li t1, 1
    slli t1, t1, 11   #mpp_mask
    csrs mstatus, t1
    
    la t4, supervisor       #load address of user-space code
    csrrw zero, mepc, t4    #set mepc to user code
    
    la t5, page_fault_handler
    csrw mtvec, t5
   
    la sp,m_stack_top
    mret

supervisor:
################## Setting up page tables ##############
    # Set value in PTE2 (Initial Mapping)
    li a0,0x81000000
    li a1, 0x82000
    slli a1, a1, 0xa
    ori a1, a1, 0x01 # | - | - | - |V
    sd a1, 16(a0)

    # To set V.A 0x0 -> P.A 0x0
    li a1, 0x82001
    slli a1, a1, 0xa
    ori a1, a1, 0x01 # | - | - | - |V
    sd a1, 0(a0)

    # Set value in PTE1 (Initial Mapping)
    li a0,0x82000000
    li a1, 0x83000
    slli a1, a1, 0xa
    ori a1, a1, 0x01 # | - | - | - |V
    sd a1, 0(a0)

    # Set Frame number in PTE0 (Initial Mapping)
    li a0,0x83000000
    li a1, 0x80000
    slli a1, a1, 0xa
    ori a1, a1, 0xef # D | A | G | - | X | W | R |V
    sd a1, 0(a0)

    li a1, 0x80001
    slli a1, a1, 0xa
    ori a1, a1, 0xef # D | A | G | - | X | W | R |V
    sd a1, 8(a0)

    # Set value in PTE1 (Code Mapping)
    li a0,0x82001000
    li a1, 0x83001
    slli a1, a1, 0xa
    ori a1, a1, 0x01 # | - | - | - |V
    sd a1, 0(a0)

    # Set value in PTE0 (Code Mapping)
    li a0,0x83001000
    li a1, 0x80001
    slli a1, a1, 0xa
    ori a1, a1, 0xfb # D | A | G | U | X | - | R |V
    sd a1, 0(a0)

    # Data Mapping
    li a1, 0x80002
    slli a1, a1, 0xa
    ori a1, a1, 0xf7 # D | A | G | U | - | W | R |V
    sd a1, 8(a0)
    

####################################################################

    # Prepare jump to user mode
    li t1, 0
    slli t1, t1, 8   #spp_mask
    csrs sstatus, t1

    # Configure satp
    la t1, satp_config 
    ld t2, 0(t1)
    sfence.vma zero, zero
    csrrw zero, satp, t2
    sfence.vma zero, zero

    li t4, 0       # load VA address of user-space code
    csrrw zero, sepc, t4    # set sepc to user code
    
    sret



###################################################################
##################### ADD CODE ONLY HERE  #########################
###################################################################
.align 4
page_fault_handler:
    addi sp,sp,-64       

    sd ra,0(sp)
    sd s0,8(sp)           
    sd t1,16(sp)
    sd t2,24(sp)
    sd t3,32(sp)
    sd t4,40(sp)
    sd t5,48(sp)
    sd t6,56(sp)

    csrr t0,mcause
    csrr t1,mtval

    li t2,12
    beq t0,t2,inst_fault

    li t2,13
    beq t0,t2,data_fault

    li t2,15
    beq t0,t2,data_fault

VPN:
    addi sp,sp,-8
    sd ra,0(sp)
    
    srli t2,t1,30
    andi t2,t2,0x1FF

    srli t3,t1,21
    andi t3,t3,0x1FF

    srli t4,t1,12
    andi t4,t4,0x1FF

    li t5,0x81000000
    slli t6,t2,3
    add t6,t6,t5

    ld a1,0(t6)
    andi a2,a1,1
    bnez a2,l2             
    call alloc_page
    srli a3,a0,12
    slli a3,a3,10
    ori a3,a3,1
    sd a3,0(t6)
    mv a1,a3
l2:
    srli a1,a1,10
    slli a1,a1,12

    slli t6,t3,3
    add t6,t6,a1
    ld a1,0(t6)
    andi a2,a1,1
    bnez a2,l1            
    call alloc_page
    srli a3,a0,12
    slli a3,a3,10
    ori a3,a3,1
    sd a3,0(t6)
    mv a1,a3
l1:
    srli a1,a1,10
    slli a1,a1,12

    slli t6,t4,3
    add t6,t6,a1                   
    ld ra,0(sp)
    addi sp,sp,8
    ret

inst_fault:
    call VPN                           
    call alloc_page                      

    mv t0,a0               
    li t1,0x80001000       
    li t2,1024         

copy_loop:
    lw t3,0(t1)
    sw t3,0(t0)
    addi t1,t1,4
    addi t0,t0,4
    addi t2,t2,-1
    bnez t2,copy_loop

    srli t0,a0,12         
    slli t0,t0,10
 
    li t1,0xfb           
    or t0,t0,t1
    sd t0,0(t6)          

    j finish

data_fault:
    call VPN               

    li t0,0x80002000
    srli t0,t0,12
    slli t0,t0,10       
    li t1,0xf7           
    or t0,t0, t1
    sd t0,0(t6)

    j finish

alloc_page:
    la a5,free_page
    ld a0,0(a5)
    li a4,4096
    add a6,a0,a4
    sd a6,0(a5)
    ret

finish:
    ld ra,0(sp)
    ld s0,8(sp)           
    ld t1,16(sp)
    ld t2,24(sp)
    ld t3,32(sp)
    ld t4,40(sp)
    ld t5,48(sp)
    ld t6,56(sp)
    addi sp,sp,64

    sfence.vma zero, zero
    mret
###################################################################
###################################################################



.align 12
user_code:
    la t1,var_count
    lw t2, 0(t1)
    addi t2, t2, 1
    sw t2, 0(t1)

    la t5, code_jump_position
    lw t3, 0(t5)
    li t4, 0x2000
    add t3, t3, t4
    sw t3, 0(t5)
    
    jalr x0, t3


.data
.align 12
var_count:  .word  0
code_jump_position: .word 0x0000


.align 8
# Value to set in satp
satp_config: .dword 0x8000000000081000

.align 8
free_page:.dword 0x84000000

.section .bss
.align 12
m_stack:
    .space 4096
m_stack_top: