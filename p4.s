.text
.globl _start
_start:
    # Seed source words at 0x00000000..0x0000000c
    lui  x5, 0x89acd        # adjust with addi to form 0x89abcdef
    addi x5, x5, -0x211
    sw   x5, 0(x0)

    lui  x5, 0xf0123
    addi x5, x5, 0x456
    sw   x5, 4(x0)

    lui  x5, 0x9a7b6
    addi x5, x5, -0x3c3
    sw   x5, 8(x0)

    addi x5, x0, 255        # 0x000000ff
    sw   x5, 12(x0)

    # Copy 13 bytes: 0x00000000 -> 0x00000100
    addi x6, x0, 0          # src = 0x000
    addi x7, x0, 256        # dst = 0x100
    addi x8, x0, 0          # i = 0
    addi x9, x0, 13         # len = 13
cpy_loop:
    beq  x8, x9, check_loads
    lbu  x10, 0(x6)
    sb   x10, 0(x7)
    addi x6, x6, 1
    addi x7, x7, 1
    addi x8, x8, 1
    beq  x0, x0, cpy_loop

check_loads:
    lb   x11, 0x100(x0)     # sign-extended byte 0 -> 0xffffffef
    lbu  x12, 0x100(x0)     # zero-extended byte 0 -> 0x000000ef
done:
    beq  x0, x0, done