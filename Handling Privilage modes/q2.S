.section .data

.global ans
ans: .space 40

.section .text
.global decrypt 

decrypt:
    lw t0,cipher_text
    la t2,ans
loop:
    lb t3,0(t0)
    beqz t3,end
    la t1,substitution
    li t5,0
    find:
        lb t4,0(t1)
        beq t4,t3,found
        addi t5,t5,1
        addi t1,t1,1
        j find
    found:
        addi t5,t5,97
        sb t5,0(t2)
        addi t2,t2,1
        addi t0,t0,1
        j loop

end:
    sb x0,0(t2)
    ret