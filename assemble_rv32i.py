import re, struct, sys

REG = {f"x{i}": i for i in range(32)}
ABI = {
    "zero": 0, "ra": 1, "sp": 2, "gp": 3, "tp": 4,
    "t0": 5, "t1": 6, "t2": 7, "s0": 8, "fp": 8, "s1": 9,
    "a0": 10, "a1": 11, "a2": 12, "a3": 13, "a4": 14, "a5": 15, "a6": 16, "a7": 17,
    "s2": 18, "s3": 19, "s4": 20, "s5": 21, "s6": 22, "s7": 23, "s8": 24, "s9": 25, "s10": 26, "s11": 27,
    "t3": 28, "t4": 29, "t5": 30, "t6": 31,
}
REG.update(ABI)

def parse_imm(tok):
    return int(tok.strip(), 0)

def enc_r(funct7, rs2, rs1, funct3, rd, opcode=0x33):
    return (funct7 << 25) | (rs2 << 20) | (rs1 << 15) | (funct3 << 12) | (rd << 7) | opcode

def enc_i(imm, rs1, funct3, rd, opcode):
    imm &= 0xFFF
    return (imm << 20) | (rs1 << 15) | (funct3 << 12) | (rd << 7) | opcode

def enc_s(imm, rs2, rs1, funct3, opcode=0x23):
    imm &= 0xFFF
    hi = (imm >> 5) & 0x7F
    lo = imm & 0x1F
    return (hi << 25) | (rs2 << 20) | (rs1 << 15) | (funct3 << 12) | (lo << 7) | opcode

def enc_b(offset, rs2, rs1, funct3, opcode=0x63):
    imm = offset & 0x1FFF
    b12 = (imm >> 12) & 1
    b10_5 = (imm >> 5) & 0x3F
    b4_1 = (imm >> 1) & 0xF
    b11 = (imm >> 11) & 1
    return (b12 << 31) | (b10_5 << 25) | (rs2 << 20) | (rs1 << 15) | (funct3 << 12) | (b4_1 << 8) | (b11 << 7) | opcode

def enc_u(imm, rd, opcode):
    return (parse_imm(imm) & 0xFFFFF000 if isinstance(imm, str) else (imm & 0xFFFFF)) << 12 | (rd << 7) | opcode

def enc_j(offset, rd, opcode=0x6F):
    imm = offset & 0x1FFFFF
    b20 = (imm >> 20) & 1
    b10_1 = (imm >> 1) & 0x3FF
    b11 = (imm >> 11) & 1
    b19_12 = (imm >> 12) & 0xFF
    return (b20 << 31) | (b19_12 << 12) | (b11 << 20) | (b10_1 << 21) | (rd << 7) | opcode

def assemble_file(path):
    lines = []
    with open(path) as f:
        for raw in f:
            line = re.split(r"[#;]", raw)[0].strip()
            if not line or line.startswith("."):
                continue
            lines.append(line)

    labels = {}
    insns = []
    pc = 0
    for line in lines:
        while ":" in line:
            lbl, rest = line.split(":", 1)
            labels[lbl.strip()] = pc
            line = rest.strip()
        if line:
            insns.append((pc, line))
            pc += 4

    words = []
    for pc, line in insns:
        parts = [p.strip() for p in re.split(r"[,\s]+", line) if p.strip()]
        op = parts[0]
        args = parts[1:]

        if op == "nop":
            words.append(enc_i(0, 0, 0, 0, 0x13))
        elif op == "lui":
            rd = REG[args[0]]
            val = parse_imm(args[1])
            words.append((val << 12) | (rd << 7) | 0x37)
        elif op == "auipc":
            rd = REG[args[0]]
            val = parse_imm(args[1])
            words.append((val << 12) | (rd << 7) | 0x17)
        elif op == "jal":
            rd = REG[args[0]]
            target = labels[args[1]] if args[1] in labels else pc + parse_imm(args[1])
            words.append(enc_j(target - pc, rd))
        elif op == "jalr":
            rd = REG[args[0]]
            m = re.match(r"([^(]+)\(([^)]+)\)", args[1])
            imm, rs1 = parse_imm(m.group(1)), REG[m.group(2)]
            words.append(enc_i(imm, rs1, 0, rd, 0x67))
        elif op in ("beq", "bne", "blt", "bge", "bltu", "bgeu"):
            f3 = {"beq":0,"bne":1,"blt":4,"bge":5,"bltu":6,"bgeu":7}[op]
            rs1, rs2 = REG[args[0]], REG[args[1]]
            target = labels[args[2]] if args[2] in labels else pc + parse_imm(args[2])
            words.append(enc_b(target - pc, rs2, rs1, f3))
        elif op in ("lb", "lh", "lw", "lbu", "lhu"):
            f3 = {"lb":0,"lh":1,"lw":2,"lbu":4,"lhu":5}[op]
            rd = REG[args[0]]
            m = re.match(r"([^(]+)\(([^)]+)\)", args[1])
            imm, rs1 = parse_imm(m.group(1)), REG[m.group(2)]
            words.append(enc_i(imm, rs1, f3, rd, 0x03))
        elif op in ("sb", "sh", "sw"):
            f3 = {"sb":0,"sh":1,"sw":2}[op]
            rs2 = REG[args[0]]
            m = re.match(r"([^(]+)\(([^)]+)\)", args[1])
            imm, rs1 = parse_imm(m.group(1)), REG[m.group(2)]
            words.append(enc_s(imm, rs2, rs1, f3))
        elif op in ("addi", "slti", "sltiu", "xori", "ori", "andi"):
            f3 = {"addi":0,"slti":2,"sltiu":3,"xori":4,"ori":6,"andi":7}[op]
            words.append(enc_i(parse_imm(args[2]), REG[args[1]], f3, REG[args[0]], 0x13))
        elif op in ("add", "sub", "sll", "slt", "sltu", "xor", "srl", "sra", "or", "and"):
            table = {
                "add": (0x00, 0), "sub": (0x20, 0), "sll": (0x00, 1),
                "slt": (0x00, 2), "sltu": (0x00, 3), "xor": (0x00, 4),
                "srl": (0x00, 5), "sra": (0x20, 5), "or": (0x00, 6), "and": (0x00, 7),
            }
            f7, f3 = table[op]
            words.append(enc_r(f7, REG[args[2]], REG[args[1]], f3, REG[args[0]]))
        else:
            raise ValueError(f"Unsupported instruction in {path}: {line}")
    return words

for p in ["p1", "p2", "p3", "p4"]:
    words = assemble_file(f"{p}.s")
    with open(f"{p}.hex", "w") as f:
        f.write("\n".join(f"{w:08x}" for w in words) + "\n")
    print(f"Assembled {p}.s -> {p}.hex ({len(words)} words)")
