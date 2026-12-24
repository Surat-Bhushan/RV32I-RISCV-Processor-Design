`timescale 1ns/1ps
module run_prog;
  parameter INIT_FILE     = "p2.hex";
  parameter EXP_REG_FILE  = "p2_regs.hex";
  parameter EXP_MEM_FILE  = "p2_mem.hex";
  parameter MEM_CHECK_LEN = 32;

  rv32i_tb #(
    .INIT_FILE(INIT_FILE),
    .EXP_REG_FILE(EXP_REG_FILE),
    .EXP_MEM_FILE(EXP_MEM_FILE),
    .MEM_CHECK_LEN(MEM_CHECK_LEN)
  ) tb ();
endmodule
