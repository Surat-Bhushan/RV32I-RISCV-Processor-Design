`timescale 1ns/1ps
module tb_branch_unit;

reg [31:0] rs1_data;
reg [31:0] rs2_data;
reg [2:0] funct3;
reg branch;

wire branch_taken;

integer passed;
integer failed;

// Instantiate branch unit
branch_unit dut (
    .rs1_data(rs1_data),
    .rs2_data(rs2_data),
    .funct3(funct3),
    .branch(branch),
    .branch_taken(branch_taken)
);

// Task to check each test case
task check;
    input [31:0] a;
    input [31:0] b;
    input [2:0] f3;
    input br;
    input expected;
    input [100*8:1] test_name;

    begin
        rs1_data = a;
        rs2_data = b;
        funct3 = f3;
        branch = br;

        #10;

        if (branch_taken === expected) begin
            $display("PASS: %0s", test_name);
            passed = passed + 1;
        end
        else begin
            $display("FAIL: %0s | Expected=%b, Got=%b",
                     test_name, expected, branch_taken);
            failed = failed + 1;
        end
    end
endtask

initial begin

    passed = 0;
    failed = 0;

    // Test 1: BEQ - equal operands
    check(32'd10, 32'd10, 3'b000, 1'b1, 1'b1, "BEQ: equal");

    // Test 2: BNE - unequal operands
    check(32'd10, 32'd20, 3'b001, 1'b1, 1'b1, "BNE: unequal");

    // Test 3: BLT - signed comparison, -1 < 1
    check(32'hFFFFFFFF, 32'd1, 3'b100, 1'b1, 1'b1, "BLT: -1 < 1");

    // Test 4: BLTU - unsigned comparison, 0xFFFFFFFF > 1
    check(32'hFFFFFFFF, 32'd1, 3'b110, 1'b1, 1'b0, "BLTU: unsigned comparison");

    // Test 5: BGE - signed comparison, 1 >= -1
    check(32'd1, 32'hFFFFFFFF, 3'b101, 1'b1, 1'b1, "BGE: 1 >= -1");

    // Test 6: BGEU - unsigned comparison, 1 < 0xFFFFFFFF
    check(32'd1, 32'hFFFFFFFF, 3'b111, 1'b1, 1'b0, "BGEU: unsigned comparison");

    // Test 7: BLT - equal operands, should be false
    check(32'd5, 32'd5, 3'b100, 1'b1, 1'b0, "BLT: equal operands");

    // Test 8: BGE - equal operands, should be true
    check(32'd5, 32'd5, 3'b101, 1'b1, 1'b1, "BGE: equal operands");

    // Test 9: Branch disabled, even though BEQ condition is true
    check(32'd10, 32'd10, 3'b000, 1'b0, 1'b0, "Branch disabled");

    // Test 10: Invalid funct3
    check(32'd10, 32'd20, 3'b010, 1'b1, 1'b0, "Invalid funct3: 010");

    // Test 11: Invalid funct3
    check(32'd10, 32'd20, 3'b011, 1'b1, 1'b0, "Invalid funct3: 011");

    // Final result
    $display("--------------------------------");
    $display("Tests passed: %0d", passed);
    $display("Tests failed: %0d", failed);
    $display("--------------------------------");

    if (failed == 0)
        $display("ALL TESTS PASSED");
    else
        $display("SOME TESTS FAILED");

    $finish;
end

endmodule