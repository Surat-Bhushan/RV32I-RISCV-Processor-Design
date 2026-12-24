`timescale 1ns/1ps
`include "rv32i_defines.vh"
//similar to dmen, same structure, different purpose. this is Harvard-style memory organization
module imem #(
  parameter DEPTH     = 1024,//words
  parameter ADDR_BITS =10, //log2(depth)
  parameter INIT_FILE = ""//has all the instructions
) (
  input  wire [31:0] addr,
  output wire [31:0] instr
);
  reg [31:0] mem [0:DEPTH-1];
  integer i;
  initial //initial is not synthesizable, yosys uses multiple d ff to implement it which is not hardware friendly
  begin
    for (i=0;i<DEPTH;i=i+1) mem[i]=32'h0000_0013;
    $readmemh(INIT_FILE, mem);
  end
wire [ADDR_BITS-1:0]word_index;
assign word_index=addr[ADDR_BITS+1:2];
assign instr=mem[word_index];
endmodule