.text
.globl _start
_start:
    addi x5, x0, 1071       # a = 1071 (fits in signed 12-bit imm: -2048..2047)
    addi x6, x0, 462        # b = 462
gcd_loop:
    beq  x5, x6, gcd_done
    blt  x5, x6, b_gt_a
    sub  x5, x5, x6         # a = a - b
    beq  x0, x0, gcd_loop
b_gt_a:
    sub  x6, x6, x5         # b = b - a
    beq  x0, x0, gcd_loop
gcd_done:
    add  x10, x5, x0        # x10 = 21 (0x15)
done:
    beq  x0, x0, done