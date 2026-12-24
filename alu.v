
`include "rv32i_defines.vh"
`timescale 1ns/1ps
module alu (
    input wire [31:0] a,
    input wire [31:0] b,
    input wire [3:0] alu_ctrl,
    output reg [31:0] result
);

    // Shift amount: only the lower 5 bits of b because the maximum shift is 2^5=32 bits
    wire [4:0] shamt;
    assign shamt = b[4:0];

    always @(*) begin

        case (alu_ctrl)

            // Arithmetic operations
            `ALU_ADD: result = a + b;
            `ALU_SUB: result = a - b;

            // Bitwise operations
            `ALU_AND: result = a & b;
            `ALU_OR:  result = a | b;
            `ALU_XOR: result = a ^ b;

            // Shift operations eg SLL: shift left logical
            `ALU_SLL: result = a << shamt;//logical: zeroes enter from right, bits leaving from left discarded, equivalent to multiplication by 2^n if overflow ignored
            `ALU_SRL: result = a >> shamt;//equiv to unsigned division by 2^n
            `ALU_SRA: result = $signed(a) >>> shamt;//arithmatic: right shift but sign bit replicated as the entering bits
            //$(signed) tells verilog to interpret as signed 2's compliment, otherwise interpreted as unsigned

            // Comparison operations
            `ALU_SLT:
                result = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;

            `ALU_SLTU://set less than unsigned
                result = (a < b) ? 32'd1 : 32'd0;
            // 1111_1111 is -1 in signed (cause then it's interpreted as 2's compliment, and 255 in unsigned)
            // Pass B unchanged
            `ALU_PASS_B: result = b;

            // Invalid control code
            default: result = 32'd0;

        endcase

    end

endmodule
