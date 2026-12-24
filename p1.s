.text
.globl _start
_start:
    # Setup loop: write 10 words at dmem[0..36]
    addi x5, x0, 0          # base/ptr = 0
    addi x6, x0, 10         # N = 10
    addi x7, x0, 0          # i = 0
    addi x8, x0, 10         # val = 10
store_loop:
    beq  x7, x6, sum_init
    sw   x8, 0(x5)
    addi x5, x5, 4
    addi x8, x8, 10
    addi x7, x7, 1
    beq  x0, x0, store_loop

sum_init:
    addi x5, x0, 0          # ptr = 0
    addi x7, x0, 0          # i = 0
    addi x10, x0, 0         # sum = 0
sum_loop:
    beq  x7, x6, done
    lw   x9, 0(x5)
    add  x10, x10, x9
    addi x5, x5, 4
    addi x7, x7, 1
    beq  x0, x0, sum_loop

done:
    beq  x0, x0, done