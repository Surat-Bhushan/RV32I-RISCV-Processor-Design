`timescale 1ns/1ps
module run_p1;
  rv32i_tb #(
    .INIT_FILE("p1.hex"),
    .EXP_REG_FILE("p1_regs.hex"),
    .EXP_MEM_FILE("p1_mem.hex"),
    .MEM_CHECK_LEN(32)
  ) tb ();
endmodule
