`timescale 1ns/1ps
`include "rv32i_defines.vh"

module imm_gen (
    input wire [31:0] instr,       // 32-bit instruction
    input wire [2:0] imm_src,      // Immediate format selector comes from rv32i_defines
    output reg [31:0] imm_out      // Sign-extended immediate
);

always @(*) begin

    case (imm_src)

        // I-type immediate
        `IMM_I:
            imm_out = {{20{instr[31]}}, instr[31:20]};

        // S-type immediate
        `IMM_S:
            imm_out = {{20{instr[31]}}, instr[31:25], instr[11:7]};

        // B-type immediate
        `IMM_B:
            imm_out = {{19{instr[31]}}, instr[31], instr[7],
                       instr[30:25], instr[11:8], 1'b0};

        // U-type immediate
        `IMM_U:
            imm_out = {instr[31:12], 12'b0};

        // J-type immediate
        `IMM_J:
            imm_out = {{11{instr[31]}}, instr[31],
                       instr[19:12], instr[20],
                       instr[30:21], 1'b0};

        // Default
        default:
            imm_out = 32'b0;

    endcase

end

endmodule
