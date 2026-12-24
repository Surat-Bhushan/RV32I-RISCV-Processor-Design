// why testbench use reg and wire of input and decoder

`include "rv32i_defines.vh"

module alu_decoder_tb;

    reg [1:0] alu_op;
    reg [2:0] funct3;
    reg funct7_5;
    reg opcode_5;

    wire [3:0] alu_ctrl;

    // Instantiate DUT
    alu_decoder dut (
        .alu_op(alu_op),
        .funct3(funct3),
        .funct7_5(funct7_5),
        .opcode_5(opcode_5),
        .alu_ctrl(alu_ctrl)
    );

    initial begin

        $dumpfile("alu_decoder.vcd");
        $dumpvars(0, alu_decoder_tb);

        $display("Time | alu_op | funct3 | f7_5 | op5 | alu_ctrl");

        // Test 1: ADD
        alu_op = `ALUOP_ADD;
        funct3 = 3'b000;
        funct7_5 = 0;
        opcode_5 = 0;
        #10;

        // Test 2: PASS B
        alu_op = `ALUOP_PASSB;
        #10;

        // Test 3: ADD (R-type)
        alu_op = `ALUOP_FUNCT;
        funct3 = 3'b000;
        funct7_5 = 0;
        opcode_5 = 1;
        #10;

        // Test 4: SUB
        funct3 = 3'b000;
        funct7_5 = 1;
        opcode_5 = 1;
        #10;

        // Test 5: SLL
        funct3 = 3'b001;
        #10;

        // Test 6: SLT
        funct3 = 3'b010;
        #10;

        // Test 7: SLTU
        funct3 = 3'b011;
        #10;

        // Test 8: XOR
        funct3 = 3'b100;
        #10;

        // Test 9: SRL
        funct3 = 3'b101;
        funct7_5 = 0;
        #10;

        // Test 10: SRA
        funct3 = 3'b101;
        funct7_5 = 1;
        #10;

        // Test 11: OR
        funct3 = 3'b110;
        #10;

        // Test 12: AND
        funct3 = 3'b111;
        #10;
        // Test 13: ADDI with funct7_5 = 1 must still decode as ADD
alu_op = `ALUOP_FUNCT;
funct3 = 3'b000;
funct7_5 = 1;
opcode_5 = 0;
#10;

// Test 14: SRAI must decode as SRA
funct3 = 3'b101;
funct7_5 = 1;
opcode_5 = 0;
#10;
        

        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("%4t | %b | %b | %b | %b | %b",
                  $time, alu_op, funct3,
                  funct7_5, opcode_5, alu_ctrl);
    end

endmodule
