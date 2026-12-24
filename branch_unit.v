`timescale 1ns/1ps //timeunit/precision 
`include "rv32i_defines.vh"
/*The branch unit decides whether a conditional branch instruction should be taken or not.
In this RISC-V processor, it compares two register values (rs1_data and rs2_data) and tells the processor whether to jump to a branch target or continue to the next instruction.*/
module branch_unit(
    input wire [31:0] rs1_data,
    input wire [31:0] rs2_data,
    input wire [2:0] funct3,
    input wire branch, //1 if it's a branch
    output wire branch_taken

);
wire eq;
assign eq=(rs1_data==rs2_data);

wire lt;
assign lt=(($signed(rs1_data)<$signed(rs2_data)));

wire ltu;//less than unsigned
assign ltu=(rs1_data<rs2_data); //interpreted as positive number by default i.e unsigned

reg cond;
always@(*) begin
    case (funct3) 
        3'b000: cond=eq;//BEQ
        3'b001: cond=!eq;//BNE
        3'b100: cond=lt;//BLT
        3'b101: cond=!lt;//BGE
        3'b110: cond=ltu;//BLTU
        3'b111: cond=!ltu;//BGEU

    default:
    cond=1'b0;

    endcase
end
assign branch_taken= branch && cond;


endmodule