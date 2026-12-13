.syntax unified
.cpu cortex-m4
.thumb
.global main

.data
values:
    .byte 13, -10, 0, 14, -18, -9, 12, -19, 16

.text
.type main, %function
.thumb_func
main:
    ldr r0, =values       
    mov r1, #9            
    mov r3, #0            
    mov r4, #0            

loop:
    ldrsb r2, [r0]       
    tst r2, #1            
    bne odd_value
    add r3, r3, r2        
    b next_element

odd_value:
    add r4, r4, #1        

next_element:
    add r0, r0, #1
    subs r1, r1, #1
    bne loop

    lsl r5, r4, #1        
    add r3, r3, r5       

stop:
    nop
    b stop
.size main, .-main
