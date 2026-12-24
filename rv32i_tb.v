`timescale 1ns/1ps

module rv32i_tb #(
    parameter INIT_FILE     = "p1.hex",
    parameter EXP_REG_FILE  = "p1_regs.hex",
    parameter EXP_MEM_FILE  = "p1_mem.hex",
    parameter MEM_CHECK_LEN = 32,
    parameter MAX_CYCLES    = 5000
);
    reg clk = 1'b0;
    reg rst = 1'b1;

    always #5 clk = ~clk;

    rv32i_top #(.INIT_FILE(INIT_FILE)) dut (
        .clk(clk),
        .rst(rst)
    );

    reg [31:0] exp_regs [0:31];
    reg [31:0] exp_mem  [0:1023];
    reg [31:0] prev_pc;

    integer cycles;
    integer pass_cnt, fail_cnt;
    integer i;
    reg     completed;

    initial begin
        $dumpfile("tb_rv32i.vcd");
        $dumpvars(0, rv32i_tb);

        $readmemh(EXP_REG_FILE, exp_regs);
        $readmemh(EXP_MEM_FILE, exp_mem);

        // Hold synchronous reset for >1 cycle
        repeat (3) @(posedge clk);
        @(negedge clk);
        rst = 1'b0;

        // Let PC advance from RESET_VECTOR (0 -> 4) before arming stall detection
        @(posedge clk);
        #1;
        prev_pc   = dut.u_core.u_pc.pc;
        cycles    = 1;
        completed = 1'b0;

        while ((cycles < MAX_CYCLES) && !completed) begin
            @(posedge clk);
            #1;
            cycles = cycles + 1;
            if (!rst && (dut.u_core.u_pc.pc == prev_pc)) begin
                completed = 1'b1;
            end else begin
                prev_pc = dut.u_core.u_pc.pc;
            end
        end

        if (!completed) begin
            $display("TIMEOUT after %0d cycles", MAX_CYCLES);
            $fatal(1);
        end

        pass_cnt = 0;
        fail_cnt = 0;

        for (i = 0; i < 32; i = i + 1) begin
            if (dut.u_core.u_regfile.regs[i] === exp_regs[i]) begin
                $display("PASS x%0d = %h", i, dut.u_core.u_regfile.regs[i]);
                pass_cnt = pass_cnt + 1;
            end else begin
                $display("FAIL x%0d: got %h expected %h", i, dut.u_core.u_regfile.regs[i], exp_regs[i]);
                fail_cnt = fail_cnt + 1;
            end
        end

        for (i = 0; i < MEM_CHECK_LEN; i = i + 1) begin
            if (dut.u_dmem.mem[i] === exp_mem[i]) begin
                $display("PASS mem[%0d] = %h", i, dut.u_dmem.mem[i]);
                pass_cnt = pass_cnt + 1;
            end else begin
                $display("FAIL mem[%0d]: got %h expected %h", i, dut.u_dmem.mem[i], exp_mem[i]);
                fail_cnt = fail_cnt + 1;
            end
        end

        $display("SUMMARY: cycles=%0d passed=%0d failed=%0d", cycles, pass_cnt, fail_cnt);
        if (fail_cnt != 0)
            $fatal(1);
        $finish;
    end
endmodule