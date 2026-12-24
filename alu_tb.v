
`include "rv32i_defines.vh"

module tb_alu;

    // Input signals
    reg [31:0] a;
    reg [31:0] b;
    reg [3:0] alu_ctrl;

    // Output signal
    wire [31:0] result;

    // Instantiate ALU
    alu uut (
        .a(a),
        .b(b),
        .alu_ctrl(alu_ctrl),
        .result(result)
    );

    // Task to test one operation
    //tast is repeatable piece of code which can have input, output, inout
    // can have multiple outputs and can have both blocking and non blocking assignments
    task check;
        input [3:0] op;
        input [31:0] x;
        input [31:0] y;
        input [31:0] expected;

        begin
            a = x;
            b = y;
            alu_ctrl = op;

            #10;

            if (result === expected)
                $display("PASS: ctrl=%b a=%h b=%h result=%h",
                         op, a, b, result);
            else
                $display("FAIL: ctrl=%b a=%h b=%h expected=%h actual=%h",
                         op, a, b, expected, result);
        end
    endtask

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, tb_alu);

        // ADD
        check(`ALU_ADD, 32'd10, 32'd5, 32'd15);//entering operation, a, b, expected output
        check(`ALU_ADD, 32'h7FFFFFFF, 32'd1, 32'h80000000);
        check(`ALU_ADD, 32'hFFFFFFFF, 32'd1, 32'h00000000);
        check(`ALU_ADD, 32'h80000000, 32'h80000000, 32'h00000000);

        // SUB
        check(`ALU_SUB, 32'd10, 32'd5, 32'd5);
        check(`ALU_SUB, 32'd0, 32'd1, 32'hFFFFFFFF);
        check(`ALU_SUB, 32'h80000000, 32'd1, 32'h7FFFFFFF);
        check(`ALU_SUB, 32'hFFFFFFFF, 32'hFFFFFFFF, 32'd0);

        // AND
        check(`ALU_AND, 32'h0000F0F0, 32'h00000FF0, 32'h000000F0);
        check(`ALU_AND, 32'hFFFFFFFF, 32'h80000000, 32'h80000000);
        check(`ALU_AND, 32'h00000000, 32'hFFFFFFFF, 32'h00000000);
        check(`ALU_AND, 32'h7FFFFFFF, 32'hFFFFFFFF, 32'h7FFFFFFF);

        // OR
        check(`ALU_OR, 32'h00000F0F, 32'h0000F0F0, 32'h0000FFFF);
        check(`ALU_OR, 32'h80000000, 32'd1, 32'h80000001);
        check(`ALU_OR, 32'h00000000, 32'hFFFFFFFF, 32'hFFFFFFFF);
        check(`ALU_OR, 32'h7FFFFFFF, 32'h80000000, 32'hFFFFFFFF);

        // XOR
        check(`ALU_XOR, 32'h0000FFFF, 32'h00000FF0, 32'h0000F00F);
        check(`ALU_XOR, 32'hFFFFFFFF, 32'hFFFFFFFF, 32'h00000000);
        check(`ALU_XOR, 32'h80000000, 32'h7FFFFFFF, 32'hFFFFFFFF);
        check(`ALU_XOR, 32'h00000000, 32'd123, 32'd123);

        // SLL
        check(`ALU_SLL, 32'd1, 32'd1, 32'd2);
        check(`ALU_SLL, 32'd1, 32'd31, 32'h80000000);
        check(`ALU_SLL, 32'h80000000, 32'd1, 32'h00000000);
        check(`ALU_SLL, 32'hFFFFFFFF, 32'd4, 32'hFFFFFFF0);

        // SRL
        check(`ALU_SRL, 32'h80000000, 32'd1, 32'h40000000);
        check(`ALU_SRL, 32'hFFFFFFFF, 32'd31, 32'd1);
        check(`ALU_SRL, 32'h7FFFFFFF, 32'd4, 32'h07FFFFFF);
        check(`ALU_SRL, 32'h00000000, 32'd5, 32'h00000000);

        // SRA
        check(`ALU_SRA, 32'h80000000, 32'd1, 32'hC0000000);
        check(`ALU_SRA, 32'hFFFFFFFF, 32'd4, 32'hFFFFFFFF);
        check(`ALU_SRA, 32'h7FFFFFFF, 32'd1, 32'h3FFFFFFF);
        check(`ALU_SRA, 32'h80000000, 32'd31, 32'hFFFFFFFF);

        // SLT (signed comparison)
        check(`ALU_SLT, 32'hFFFFFFFF, 32'd1, 32'd1);
        check(`ALU_SLT, 32'h80000000, 32'h7FFFFFFF, 32'd1);
        check(`ALU_SLT, 32'h7FFFFFFF, 32'hFFFFFFFF, 32'd0);
        check(`ALU_SLT, 32'd0, 32'd0, 32'd0);

        // SLTU (unsigned comparison)
        check(`ALU_SLTU, 32'hFFFFFFFF, 32'd1, 32'd0);
        check(`ALU_SLTU, 32'h80000000, 32'h7FFFFFFF, 32'd0);
        check(`ALU_SLTU, 32'd1, 32'hFFFFFFFF, 32'd1);
        check(`ALU_SLTU, 32'd0, 32'd0, 32'd0);

        // PASS B
        check(`ALU_PASS_B, 32'd10, 32'd20, 32'd20);
        check(`ALU_PASS_B, 32'h00000000, 32'h80000000, 32'h80000000);
        check(`ALU_PASS_B, 32'h7FFFFFFF, 32'hFFFFFFFF, 32'hFFFFFFFF);
        check(`ALU_PASS_B, 32'hFFFFFFFF, 32'h00000000, 32'h00000000);

        // Invalid control code
        check(4'b1011, 32'd10, 32'd20, 32'd0);

       
        check(`ALU_SLL, 32'd1, 32'd33, 32'd2);// b = 33 = 000...00100001 so lower 5 bits would be just shamt=1
        $finish;

    end

endmodule
