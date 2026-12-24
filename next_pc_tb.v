`timescale 1ns/1ps
`include "rv32i_defines.vh"
module next_pc_tb;
    reg [31:0] pc, imm, rs1; reg bt, jmp, jr;
    wire [31:0] pcn, pc4;
    integer pass = 0, fail = 0;
    next_pc dut (.pc(pc), .imm(imm), .rs1_data(rs1), .branch_taken(bt),
        .jump(jmp), .jalr(jr), .pc_next(pcn), .pc_plus4(pc4));

    task check(input [31:0] p, i, r, input b, j, l,
               input [31:0] exp, input [8*48:1] name);
        begin
            pc=p; imm=i; rs1=r; bt=b; jmp=j; jr=l; #1;
            if (pcn===exp) begin pass=pass+1;
                $display("PASS %0s : pc_next=%h",name,pcn); end
            else begin fail=fail+1;
                $display("FAIL %0s : got %h exp %h",name,pcn,exp); end
        end
    endtask

    initial begin
        $dumpfile("tb_next_pc.vcd"); $dumpvars(0, next_pc_tb);
        check(32'h40, 32'h0,  32'h0, 0,0,0, 32'h44, "sequential pc+4");
        check(32'h40, 32'h10, 32'h0, 1,0,0, 32'h50, "branch taken forward");
        check(32'h40, 32'hFFFFFFE0, 32'h0, 1,0,0, 32'h20, "branch taken back -32");
        check(32'h40, 32'h10, 32'h0, 0,0,0, 32'h44, "branch not taken");
        check(32'h40, 32'h100,32'h0, 0,1,0, 32'h140,"JAL pc+imm");
        check(32'h40, 32'h8,  32'h1000, 0,1,1, 32'h1008, "JALR rs1+imm");
        check(32'h40, 32'h7,  32'h1000, 0,1,1, 32'h1006, "JALR clears LSB");
        check(32'h40, 32'h0,  32'h1001, 0,1,1, 32'h1000, "JALR odd rs1 -> even");
        check(32'h40, 32'hFFFFFFFF, 32'h1000, 0,1,1, 32'h0FFE, "JALR rs1-1, LSB clear");
        check(32'h40, 32'h100, 32'h2000, 1, 1, 0, 32'h140, "JAL priority over branch");
        // jalr must win over branch_taken
        check(32'h40, 32'h8, 32'h2000, 1,1,1, 32'h2008, "JALR priority over branch");
        // pc_plus4 always available
        pc=32'h1234; #1;
        if (pc4===32'h1238) begin pass=pass+1;
            $display("PASS pc_plus4 exported"); end
        else begin fail=fail+1;
            $display("FAIL pc_plus4 : got %h exp 32'h1238", pc4); end

        $display("\n=== tb_next_pc: TESTS PASSED %0d/%0d ===", pass, pass+fail);
        if (fail != 0) $fatal(1, "tb_next_pc FAILED");
        $finish;
    end
endmodule