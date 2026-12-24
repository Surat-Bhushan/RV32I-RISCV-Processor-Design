`timescale 1ns/1ps
module run_p2;
  rv32i_tb #(
    .INIT_FILE("p2.hex"),
    .EXP_REG_FILE("p2_regs.hex"),
    .EXP_MEM_FILE("p2_mem.hex"),
    .MEM_CHECK_LEN(32)
  ) tb ();
endmodule
