.text
.globl _start
_start:
    lui  x5, 0x00000        # helper if needed
    addi x5, x0, 64         # addr = 0x00000040
    addi x6, x0, 0          # a = F(0) = 0
    addi x7, x0, 1          # b = F(1) = 1
    addi x8, x0, 0          # count = 0
    addi x9, x0, 15         # limit = 15
fib_loop:
    beq  x8, x9, fib_done
    sw   x6, 0(x5)
    add  x11, x6, x7        # next = a + b
    add  x6, x7, x0         # a = b
    add  x7, x11, x0        # b = next
    addi x5, x5, 4
    addi x8, x8, 1
    beq  x0, x0, fib_loop
fib_done:
    add  x10, x8, x0        # count = 15 (0x0f)
done:
    beq  x0, x0, done