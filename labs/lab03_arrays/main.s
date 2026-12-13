.syntax unified
.cpu cortex-m4
.thumb
.global main

.data
.balign 4
numbers:
    .word 10, 20, 30, 40, 50

.text
.type main, %function
.thumb_func
main:
    ldr r0, =numbers

    ldr r1, [r0, #16]
    ldr r2, [r0, #12]
    str r2, [r0, #16]

    ldr r3, [r0, #8]
    str r3, [r0, #12]

    ldr r4, [r0, #4]
    str r4, [r0, #8]

    ldr r5, [r0, #0]
    str r5, [r0, #4]

    str r1, [r0, #0]

stop:
    nop
    b stop
.size main, .-main
