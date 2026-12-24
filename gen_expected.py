# P1 expected: sum of [10, 20, ..., 100] = 550 (0x226)
regs = [0]*32
vals = [10,20,30,40,50,60,70,80,90,100]
regs[5]=40; regs[6]=10; regs[7]=10; regs[8]=110; regs[9]=100; regs[10]=sum(vals)
open("p1_regs.hex","w").write("".join(f"{r&0xffffffff:08x}\n" for r in regs))
mem = [0]*1024
for i,v in enumerate(vals): mem[i]=v
open("p1_mem.hex","w").write("".join(f"{w&0xffffffff:08x}\n" for w in mem))

# P2 expected: gcd(1071, 462) = 21
regs = [0]*32
regs[5]=21; regs[6]=21; regs[10]=21
open("p2_regs.hex","w").write("".join(f"{r&0xffffffff:08x}\n" for r in regs))
open("p2_mem.hex","w").write("00000000\n"*1024)

# P3 expected: first 15 Fibonacci words at 0x40 (word 16..30), x10=15
fib = [0, 1]
while len(fib) < 15: fib.append(fib[-1] + fib[-2])
regs = [0]*32
regs[5]=0x40 + 15*4; regs[6]=fib[-1]; regs[7]=fib[-1]+fib[-2]; regs[8]=15; regs[9]=15; regs[10]=15; regs[11]=fib[-1]+fib[-2]
open("p3_regs.hex","w").write("".join(f"{r&0xffffffff:08x}\n" for r in regs))
mem = [0]*1024
for i,v in enumerate(fib): mem[16+i]=v
open("p3_mem.hex","w").write("".join(f"{w&0xffffffff:08x}\n" for w in mem))

# P4 expected: 13 bytes copied from 0x000 -> 0x100 (word 64..67), lb in x11, lbu in x12
src_words = [0x89abcdef, 0xf0123456, 0x9a7b5c3d, 0x000000ff]
src_bytes = bytearray()
for w in src_words: src_bytes += w.to_bytes(4, "little")
dst_bytes = bytearray(src_bytes)
for i in range(13): dst_bytes[0x100 + i] = src_bytes[i]
mem = [0]*1024
for w_idx in range(1024):
    chunk = bytes(dst_bytes[4*w_idx:4*w_idx+4]) if 4*w_idx < len(dst_bytes) else b"\x00\x00\x00\x00"
    chunk = chunk.ljust(4, b"\x00")
    mem[w_idx] = int.from_bytes(chunk, "little")
open("p4_mem.hex","w").write("".join(f"{w&0xffffffff:08x}\n" for w in mem))

regs = [0]*32
regs[5]=255; regs[6]=13; regs[7]=269; regs[8]=13; regs[9]=13; regs[10]=src_bytes[12]
b0 = src_bytes[0]
regs[11] = (b0 - 256) if (b0 & 0x80) else b0
regs[12] = b0
open("p4_regs.hex","w").write("".join(f"{r&0xffffffff:08x}\n" for r in regs))
