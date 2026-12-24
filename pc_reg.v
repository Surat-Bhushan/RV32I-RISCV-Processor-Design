`timescale 1ns/1ps
`include "rv32i_defines.vh"
module pc_reg #(
  parameter RESET_VECTOR= 32'h0000_0000
)(
  input wire clk,
  input wire rst,
  input wire [31:0] pc_next,
  output reg [31:0] pc);
  always @(posedge clk)
  begin 
    if(rst) pc<=RESET_VECTOR;
    else pc<=pc_next;
  end
endmodule
