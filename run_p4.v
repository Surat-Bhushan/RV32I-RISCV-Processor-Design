`timescale 1ns/1ps
module run_p4;
  rv32i_tb #(
    .INIT_FILE("p4.hex"),
    .EXP_REG_FILE("p4_regs.hex"),
    .EXP_MEM_FILE("p4_mem.hex"),
    .MEM_CHECK_LEN(128)
  ) tb ();
endmodule
