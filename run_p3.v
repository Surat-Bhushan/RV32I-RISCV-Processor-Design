`timescale 1ns/1ps
module run_p3;
  rv32i_tb #(
    .INIT_FILE("p3.hex"),
    .EXP_REG_FILE("p3_regs.hex"),
    .EXP_MEM_FILE("p3_mem.hex"),
    .MEM_CHECK_LEN(32)
  ) tb ();
endmodule
