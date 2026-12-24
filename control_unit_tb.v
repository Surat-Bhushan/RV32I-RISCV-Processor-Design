`timescale 1ns/1ps
`include "rv32i_defines.vh"
module tb_control_unit;
    reg [6:0] opcode;
    wire reg_write, alu_src_a, alu_src_b, mem_write, mem_read, branch, jump, jalr;
    wire [2:0] imm_src; wire [1:0] result_src, alu_op;
    integer pass = 0, fail = 0;

    control_unit dut (.opcode(opcode), .reg_write(reg_write), .imm_src(imm_src),
        .alu_src_a(alu_src_a), .alu_src_b(alu_src_b), .mem_write(mem_write),
        .mem_read(mem_read), .result_src(result_src), .branch(branch),
        .jump(jump), .jalr(jalr), .alu_op(alu_op));

    // packed expectation: {rw,imm_src,srca,srcb,mw,mr,result_src,br,jmp,jalr,aluop}
    task check(input [6:0] op, input exp_rw, input [2:0] exp_is,
               input exp_sa, input exp_sb, input exp_mw, input exp_mr, input [1:0] exp_rs,
               input exp_br, input exp_j, input exp_jr, input [1:0] exp_ao,
               input [8*48:1] name);
        reg ok;
        begin
            opcode = op; #1;
            ok = (reg_write===exp_rw) && (imm_src===exp_is) &&
                 (alu_src_a===exp_sa) && (alu_src_b===exp_sb) &&
                 (mem_write===exp_mw) && (mem_read===exp_mr) &&
                 (result_src===exp_rs) && (branch===exp_br) &&
                 (jump===exp_j) && (jalr===exp_jr) && (alu_op===exp_ao);
            if (ok) begin pass=pass+1; $display("PASS %0s", name); end
            else begin fail=fail+1;
                $display("FAIL %0s", name);
                $display("  got rw=%b is=%b sa=%b sb=%b mw=%b mr=%b rs=%b br=%b j=%b jr=%b ao=%b",
                    reg_write,imm_src,alu_src_a,alu_src_b,mem_write,mem_read,
                    result_src,branch,jump,jalr,alu_op);
                $display("  exp rw=%b is=%b sa=%b sb=%b mw=%b mr=%b rs=%b br=%b j=%b jr=%b ao=%b",
                    exp_rw,exp_is,exp_sa,exp_sb,exp_mw,exp_mr,exp_rs,exp_br,
                    exp_j,exp_jr,exp_ao);
            end
        end
    endtask

    initial begin
        $dumpfile("tb_control_unit.vcd"); $dumpvars(0, tb_control_unit);
//      rw  imm_src  sa sb mw mr result_src br j jr alu_op        
        check(`OP_R,       1'b1, `IMM_I, 0,0,0,0, `RES_ALU,  0,0,0, `ALUOP_FUNCT, "R-type");
        check(`OP_I,       1'b1, `IMM_I, 0,1,0,0, `RES_ALU,  0,0,0, `ALUOP_FUNCT, "I-type ALU");
        check(`OP_LOAD,    1'b1, `IMM_I, 0,1,0,1, `RES_MEM,  0,0,0, `ALUOP_ADD,   "Load");
        check(`OP_STORE,   1'b0, `IMM_S, 0,1,1,0, `RES_ALU,  0,0,0, `ALUOP_ADD,   "Store");
        check(`OP_BRANCH,  1'b0, `IMM_B, 0,0,0,0, `RES_ALU,  1,0,0, `ALUOP_ADD,   "Branch");
        check(`OP_JAL,     1'b1, `IMM_J, 0,0,0,0, `RES_PC4,  0,1,0, `ALUOP_ADD,   "JAL");
        check(`OP_JALR,    1'b1, `IMM_I, 0,1,0,0, `RES_PC4,  0,1,1, `ALUOP_ADD,   "JALR");
        check(`OP_LUI,     1'b1, `IMM_U, 0,1,0,0, `RES_ALU,  0,0,0, `ALUOP_PASSB, "LUI");
        check(`OP_AUIPC,   1'b1, `IMM_U, 1,1,0,0, `RES_ALU,  0,0,0, `ALUOP_ADD,   "AUIPC");
        check(`OP_SYSTEM,  1'b0, `IMM_I, 0,0,0,0, `RES_ALU,  0,0,0, `ALUOP_ADD,   "SYSTEM=NOP");
        check(`OP_FENCE,   1'b0, `IMM_I, 0,0,0,0, `RES_ALU,  0,0,0, `ALUOP_ADD,   "FENCE=NOP");
        check(7'b1111111,  1'b0, `IMM_I, 0,0,0,0, `RES_ALU,  0,0,0, `ALUOP_ADD,   "illegal=NOP");
        check(7'b0000000,  1'b0, `IMM_I, 0,0,0,0, `RES_ALU,  0,0,0, `ALUOP_ADD,   "zero opcode=NOP");
        $display("\n=== tb_control_unit: TESTS PASSED %0d/%0d ===", pass, pass+fail);
        if (fail != 0) $fatal(1, "tb_control_unit FAILED");
        $finish;
    end
endmodule