# Single-Cycle RV32I RISC-V Processor (Verilog HDL)

A modular 32-bit Harvard-architecture single-cycle RISC-V processor (`rv32i_top` / `rv32i_core`) implemented in Verilog with `rv32i_defines.vh` control/ALU macros, a byte-lane-aware load/store unit (`lsu`), parameterized `1024 x 32` instruction and data memories (`imem`, `dmem`), unit-level testbenches, a Python assembler (`assemble_rv32i.py`), an expected-state generator (`gen_expected.py`), and a self-checking top-level testbench (`rv32i_tb.v`)[cite: 47, 48, 49, 50, 51, 52, 53, 54].

## Architecture Overview

- **Fetch & PC Logic:** `pc_reg` holds the 32-bit PC (`RESET_VECTOR = 32'h0000_0000`); `next_pc` computes `PC + 4`, `PC + imm` (branches and `JAL`), and `(rs1 + imm) & ~1` (`JALR`) with `JALR` highest priority[cite: 48, 51, 52].
- **Decode & Control:** `control_unit` generates datapath control signals from the 7-bit opcode (`mem_read` is exposed on `rv32i_core` and currently left unconnected in `rv32i_top`)[cite: 48, 49, 51]. `alu_decoder` combines `alu_op`, `funct3`, `funct7_5` (`instr[30]`), and `opcode_5` (`instr[5]`) to drive `alu_ctrl`[cite: 48, 49, 52].
- **Immediates & Operands:** `imm_gen` decodes I-, S-, B-, U-, and J-type immediates[cite: 49, 52]. `mux2 #(32)` selects `rs1`/`PC` (`alu_src_a`) and `rs2`/`imm` (`alu_src_b`)[cite: 48, 52].
- **Execution & Branches:** `alu` implements `ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLL` (5-bit `shamt`), `SRL`, `SRA`, `SLT`, `SLTU`, and `ALU_PASS_B`[cite: 49, 52]. `branch_unit` evaluates `BEQ`, `BNE`, `BLT`, `BGE`, `BLTU`, and `BGEU`[cite: 52].
- **Register File:** `regfile` implements 32 x 32-bit registers with asynchronous reads, synchronous reset, and `x0` hardwired to `0` on reads and writes[cite: 47, 54].
- **Memory & Writeback:** `lsu` handles `SB`/`SH`/`SW` byte-lane replication and `wstrb` generation plus `LB`/`LH`/`LW`/`LBU`/`LHU` sign/zero extension[cite: 48, 52]. `dmem` (`1024 x 32`, `addr[11:2]`) uses asynchronous reads and clocked byte-strobed writes[cite: 48, 51, 52]. `mux4 #(32)` selects `alu_result`, `load_data`, `pc_plus4`, or `32'd0` for writeback[cite: 48, 52].

## Repository Layout

- **RTL & Header:** `rv32i_defines.vh`, `rv32i_top.v`, `rv32i_core.v`, `pc_reg.v`, `next_pc.v`, `control_unit.v`, `alu_decoder.v`, `imm_gen.v`, `regfile.v`, `alu.v`, `branch_unit.v`, `lsu.v`, `dmem.v`, `imem.v`, `mux2.v`, `mux4.v`, `adder.v`[cite: 47, 48, 49, 51, 52, 53, 54]
- **Unit Testbenches:** `alu_decoder_tb.v`, `alu_tb.v`, `branch_unit_tb.v`, `control_unit_tb.v`, `imm_gen_tb.v`, `lsu_tb.v`, `mux_tb.v`, `next_pc_tb.v`, `regfile_tb.v`[cite: 52, 54]
- **Top-Level Verification:** `rv32i_tb.v`, `run_p1.v`, `run_p2.v`, `run_p3.v`, `run_p4.v`, `run_prog.v`[cite: 50, 54]
- **Programs & Tooling:** `p1.s`–`p4.s`, `assemble_rv32i.py`, `gen_expected.py`, `program.hex`[cite: 52, 53]
- **Artifacts:** `rv32i_core_rtl.svg` (RTL schematic export)[cite: 54]

## Instruction Memory & Hex Loading

- `imem` pre-fills all words with `NOP` (`32'h0000_0013`) before `$readmemh(INIT_FILE, mem)`[cite: 51, 52].
- `rv32i_top` defaults `INIT_FILE` to `""` so programs can be passed via testbench parameters without requiring `program.hex`[cite: 50, 51]. Ensure `imem.v` guards `$readmemh` with `if (INIT_FILE != "")` so empty-init simulations do not error or warn.

## Running Verification

1. Generate hex images and expected dumps:

```bash
python3 assemble_rv32i.py
python3 gen_expected.py
```

2. Run top-level programs (`p1`–`p4`) with Icarus Verilog (`iverilog` + `vvp`):

```bash
for p in p1 p2 p3 p4; do
  iverilog -g2012 -Wall -I. -s "run_${p}" -o "sim_${p}.vvp" \
    rv32i_defines.vh adder.v alu_decoder.v alu.v branch_unit.v control_unit.v \
    dmem.v imem.v imm_gen.v lsu.v mux2.v mux4.v next_pc.v pc_reg.v regfile.v \
    rv32i_core.v rv32i_top.v rv32i_tb.v "run_${p}.v"
  vvp "sim_${p}.vvp" | tee "${p}.log"
done
```

3. Run individual module testbenches (`*_tb.v`) standalone against their corresponding RTL module and `rv32i_defines.vh`[cite: 49, 52, 54].

## Known Caveats & Next Steps

- **`p4.s` constant encoding:** `lui x5, 0x89acd` + `addi x5, x5, -0x211` produces `0x89accdef` due to `addi` sign extension (adjust `lui` to `0x89ace` if `0x89abcdef` is intended).
- **Control cleanup:** `control_unit` asserts `jump` alongside `jalr` on `OP_JALR` (harmless because `next_pc` masks `jump` with `!jalr`, but clearing `jump` is cleaner)[cite: 48, 52].
- **Synthesis portability:** `initial` loops and `$readmemh` are simulation/BRAM-inference constructs; add a synchronous load port or target-specific BRAM init for FPGA/ASIC bring-up[cite: 51, 52].
