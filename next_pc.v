`timescale 1ns/1ps
// next_pc.v - next program counter selection
`include "rv32i_defines.vh"
//next pc calculates the target in case of branch and jump instructions and pc+4 also. 
//return address is pc+4 which is  is stored in rd in case of jump instructions. this write back is controlled by result_src
//branch has traget in next_pc in case branch taken, and pc+4 in next_pc if branch is not taken
module next_pc (
    input  wire [31:0] pc,
    input  wire [31:0] imm,
    input  wire [31:0] rs1_data,
    input  wire        branch_taken,
    input  wire        jump,
    input  wire        jalr,
    output wire [31:0] pc_next,
    output wire [31:0] pc_plus4
);

    wire [31:0] pc_target;  // pc + imm  (JAL and taken branches)
    wire [31:0] jalr_raw;   // rs1 + imm (JALR, before LSB clear)
    wire [31:0] jalr_target;// rs1 + imm (JALR, after LSB clear, final target)

    adder u_add4    (.a(pc),       .b(32'd4), .y(pc_plus4)); //pc+4 outputs
    adder u_addtgt  (.a(pc),       .b(imm),   .y(pc_target));//pc+imm
    adder u_addjalr (.a(rs1_data), .b(imm),   .y(jalr_raw));//rs1+imm 

    // RISC-V requires JALR to clear bit 0 of the computed target.
    assign jalr_target = {jalr_raw[31:1], 1'b0};

    // take_offset covers JAL and taken branches (both compute pc + imm)
   // This is a control signal sent to u_mux_offset that decides whether we should select PC + imm instead of PC + 4.
    wire take_offset = (jump && !jalr) || branch_taken;

    wire [31:0] seq_or_offset;
    mux2 #(32) u_mux_offset (// if 0 then pc+4 goes, if 1 then pc_imm goes 
        .d0(pc_plus4), .d1(pc_target), .sel(take_offset), .y(seq_or_offset)
    );

    // JALR has highest priority
    mux2 #(32) u_mux_jalr ( //output of u_mux_offset and jalr target comes here. this one gives the final next_pc as output, which is given to pc register on clock edge or to write back
        .d0(seq_or_offset),
        .d1(jalr_target),
        .sel(jalr),
        .y(pc_next)
    );

endmodule