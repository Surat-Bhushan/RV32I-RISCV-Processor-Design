# Single-Cycle RV32I RISC-V Processor

A 32-bit single-cycle RISC-V processor (RV32I) written in Verilog, with a Harvard memory split, a byte-aligned load/store unit, unit testbenches, a small Python assembler, and four end-to-end verification programs.

<img width="945" height="413" alt="Screenshot 2026-12-26 101454" src="https://github.com/user-attachments/assets/a4ebac5d-c1f8-4386-8215-fdff0fb9b5ce" />

> [NOTE] : rv32i_top rtl schematic shown in the above image is more clear to view in the 'schematic_top.pdf' file of repo. GitHub's web preview compresses large PDFs, making signal names and block labels appear blurry. Download the file (raw) locally to inspect the core internals clearly.'schematic_top.sch' file is also present.

<img width="1897" height="512" alt="Screenshot 2026-12-26 102257" src="https://github.com/user-attachments/assets/f0b5240c-53f5-4d44-8748-be8647f86b1c" />

> [NOTE] : rv32i_core rtl schematic shown in the above image is more clear to view in the 'schematic_core.pdf' file of repo. GitHub's web preview compresses large PDFs, making signal names and block labels appear blurry. Download the file (raw) locally to inspect the core internals clearly.'schematic_core.sch' file is also present.

## Specifications

* **ISA & Execution:** RV32I base integer subset (R, I, S, B, U, J formats), single-cycle execution per instruction after synchronous reset to `0x0000_0000`
* **Memory Organization:** Harvard architecture with separate instruction memory (`imem`) and data memory (`dmem`), each `1024 x 32` words (4 KB)
* **Registers:** 32 x 32-bit registers (`x0`–`x31`), async reads, sync writes, `x0` hardwired to `0`
* **ALU Operations:** `ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLL`, `SRL`, `SRA` (signed arithmetic shift), `SLT`, `SLTU`, and `ALU_PASS_B`
* **Branches & Jumps:** `BEQ`, `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU`, `JAL`, and `JALR` (target masked with `~1`, highest priority)
* **Load / Store Unit:** `SB`, `SH`, `SW` with byte-lane `wstrb` strobes; `LB`, `LH`, `LW`, `LBU`, `LHU` with sign/zero extension
* **Hex Loading:** `imem` pre-fills with `NOP` (`0x0000_0013`) and accepts an optional `INIT_FILE` override so you do not need a hardcoded `program.hex` to run tests

## What's in the Repo

### Core RTL & Header
* `rv32i_defines.vh` — Opcodes, immediate selectors, `ALUOP_*`, `RES_*`, and `ALU_*` macros
* `rv32i_top.v` — Top-level wrapper hooking up the core, `imem`, and `dmem`
* `rv32i_core.v` — Main datapath and control wiring
* `pc_reg.v` — Program counter register with sync reset
* `next_pc.v` — Next-PC logic for `PC + 4`, branches, `JAL`, and `JALR`
* `control_unit.v` — Main opcode decoder
* `alu_decoder.v` — Secondary decoder using `alu_op`, `funct3`, `funct7_5`, and `opcode_5`
* `imm_gen.v` — Immediate extractor and sign extender
* `regfile.v` — 32-register file with `x0` protection
* `alu.v` — 32-bit ALU
* `branch_unit.v` — Signed/unsigned branch comparator
* `lsu.v` — Byte-lane store strobe and load sign/zero extension unit
* `dmem.v` — Data memory (async read, sync byte-strobed write)
* `imem.v` — Instruction memory (`$readmemh` over `NOP`-filled array)
* `mux2.v`, `mux4.v`, `adder.v` — Parameterized muxes and 32-bit adder
* 
### Testbenches & Scripts
* `rv32i_tb.v` — Self-checking top-level testbench that waits for PC self-stall and checks `regs[0:31]` plus `dmem`[cite: 50]
* `run_p1.v`–`run_p4.v`, `run_prog.v` — Wrapper modules that bind `rv32i_tb` to specific programs
* `assemble_rv32i.py` — Minimal Python assembler for `p1.s`–`p4.s`
* `gen_expected.py` — Generates expected register (`*_regs.hex`) and memory (`*_mem.hex`) dumps
* `rv32i_core_rtl.svg` — Exported RTL schematic view
* **Individual module testbenches:** The repo also includes standalone unit testbenches (`alu_decoder_tb.v`, `alu_tb.v`, `branch_unit_tb.v`, `control_unit_tb.v`, `imm_gen_tb.v`, `lsu_tb.v`, `mux_tb.v`, `next_pc_tb.v`, `regfile_tb.v`) to verify each block in isolation before full-core runs
  
## Test Programs (P1–P4)

* **P1 (`p1.s`):** Stores `10, 20, ..., 100` into `dmem[0..36]`, reads them back with `lw`, and sums them into `x10` (`550` / `0x226`)
* **P2 (`p2.s`):** Computes `gcd(1071, 462) = 21` (`0x15`) in `x10` using subtraction loops and `blt`
* **P3 (`p3.s`):** Generates the first 15 Fibonacci words at byte address `0x40` (words `16..30`) and puts `15` in `x10`
* **P4 (`p4.s`):** Seeds 4 words at `0x000..0x00c`, copies 13 bytes to `0x100` via `lbu`/`sb`, and checks `lb` (`x11`) vs `lbu` (`x12`)
  
## How to Run

1. Assemble the programs and generate expected dumps:

```bash
python3 assemble_rv32i.py
python3 gen_expected.py
```

2. Run all four programs with Icarus Verilog (`iverilog` + `vvp`):

```bash
for p in p1 p2 p3 p4; do
  iverilog -g2012 -Wall -I. -s "run_${p}" -o "sim_${p}.vvp" \
    rv32i_defines.vh adder.v alu_decoder.v alu.v branch_unit.v control_unit.v \
    dmem.v imem.v imm_gen.v lsu.v mux2.v mux4.v next_pc.v pc_reg.v regfile.v \
    rv32i_core.v rv32i_top.v rv32i_tb.v "run_${p}.v"
  vvp "sim_${p}.vvp" | tee "${p}.log"
done
```

3. Run a module testbench on its own (example):

```bash
iverilog -g2012 -Wall -I. -o sim_alu.vvp alu.v alu_tb.v
vvp sim_alu.vvp
```

### If you spot any bugs or have suggestions for improving the RTL or testbenches, please let me know via GitHub issues or at bhushansurat4@gmail.com.
