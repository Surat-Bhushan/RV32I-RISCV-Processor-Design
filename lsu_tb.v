
`timescale 1ns/1ps
`include "rv32i_defines.vh"

module lsu_tb;

    reg  [1:0]  addr_lsb;
    reg  [2:0]  funct3;
    reg  [31:0] store_data;
    reg  [31:0] mem_rdata;
    reg         mem_write;

    wire [31:0] mem_wdata;
    wire [3:0]  wstrb;
    wire [31:0] load_data;

    integer pass = 0, fail = 0;

    lsu dut (
        .addr_lsb(addr_lsb),
        .funct3(funct3),
        .store_data(store_data),
        .mem_rdata(mem_rdata),
        .mem_write(mem_write),
        .mem_wdata(mem_wdata),
        .wstrb(wstrb),
        .load_data(load_data)
    );

    task check(
        input [1:0]    lsb,
        input [2:0]    f3,
        input [31:0]   sdata,
        input [31:0]   rdata,
        input          mw,
        input [31:0]   exp_wdata,
        input [3:0]    exp_wstrb,
        input [31:0]   exp_ldata,
        input [8*48:1] name
    );
        reg ok;
        begin
            addr_lsb   = lsb;
            funct3     = f3;
            store_data = sdata;
            mem_rdata  = rdata;
            mem_write  = mw;
            #1;

            ok = (mem_wdata === exp_wdata) &&
                 (wstrb     === exp_wstrb) &&
                 (load_data === exp_ldata);

            if (ok) begin
                pass = pass + 1;
                $display("PASS %0s", name);
            end
            else begin
                fail = fail + 1;
                $display("FAIL %0s", name);
                $display("    got wdata=%h wstrb=%b ldata=%h", mem_wdata, wstrb, load_data);
                $display("    exp wdata=%h wstrb=%b ldata=%h", exp_wdata, exp_wstrb, exp_ldata);
            end
        end
    endtask

    initial begin
        $dumpfile("tb_lsu.vcd");
        $dumpvars(0, lsu_tb);

        // Store tests (mem_write = 1)
        check(2'b00, 3'b000, 32'h1234568A, 32'h0, 1'b1, 32'h8A8A8A8A, 4'b0001, 32'h0, "SB addr=00");
        check(2'b01, 3'b000, 32'h1234568A, 32'h0, 1'b1, 32'h8A8A8A8A, 4'b0010, 32'h0, "SB addr=01");
        check(2'b10, 3'b000, 32'h1234568A, 32'h0, 1'b1, 32'h8A8A8A8A, 4'b0100, 32'h0, "SB addr=10");
        check(2'b11, 3'b000, 32'h1234568A, 32'h0, 1'b1, 32'h8A8A8A8A, 4'b1000, 32'h0, "SB addr=11");

        check(2'b00, 3'b001, 32'h12348001, 32'h0, 1'b1, 32'h80018001, 4'b0011, 32'h0, "SH addr=00");
        check(2'b10, 3'b001, 32'h12347FFF, 32'h0, 1'b1, 32'h7FFF7FFF, 4'b1100, 32'h0, "SH addr=10");

        check(2'b00, 3'b010, 32'hDEADBEEF, 32'h0, 1'b1, 32'hDEADBEEF, 4'b1111, 32'h0, "SW addr=00");

        check(2'b00, 3'b111, 32'hCAFEBABE, 32'h0, 1'b1, 32'hCAFEBABE, 4'b0000, 32'h0, "Store invalid funct3");
        // Store disabled (mem_write = 0)
        check(2'b00, 3'b010, 32'hDEADBEEF, 32'h11223344, 1'b0, 32'hDEADBEEF, 4'b0000, 32'h11223344, "mem_write=0 SW");

        // Load tests (mem_write = 0)
        check(2'b00, 3'b000, 32'h0, 32'h12345680, 1'b0, 32'h0, 4'b0000, 32'hFFFFFF80, "LB addr=00 neg");
        check(2'b01, 3'b000, 32'h0, 32'h12347F00, 1'b0, 32'h0, 4'b0000, 32'h0000007F, "LB addr=01 pos");
        check(2'b10, 3'b000, 32'h0, 32'h129A0000, 1'b0, 32'h0, 4'b0000, 32'hFFFFFF9A, "LB addr=10 neg");
        check(2'b11, 3'b000, 32'h0, 32'h81000000, 1'b0, 32'h0, 4'b0000, 32'hFFFFFF81, "LB addr=11 neg");

        check(2'b00, 3'b001, 32'h0, 32'h12348000, 1'b0, 32'h0, 4'b0000, 32'hFFFF8000, "LH addr=00 neg");
        check(2'b10, 3'b001, 32'h0, 32'h7FFF0000, 1'b0, 32'h0, 4'b0000, 32'h00007FFF, "LH addr=10 pos");

        check(2'b00, 3'b010, 32'h0, 32'hA5A55A5A, 1'b0, 32'h0, 4'b0000, 32'hA5A55A5A, "LW");

        check(2'b11, 3'b100, 32'h0, 32'hF3000000, 1'b0, 32'h0, 4'b0000, 32'h000000F3, "LBU addr=11");
        check(2'b10, 3'b101, 32'h0, 32'hABCD0000, 1'b0, 32'h0, 4'b0000, 32'h0000ABCD, "LHU addr=10");

        $display("\n=== tb_lsu: TESTS PASSED %0d/%0d ===", pass, pass + fail);

        if (fail != 0)
            $fatal(1, "tb_lsu FAILED");

        $finish;
    end

endmodule