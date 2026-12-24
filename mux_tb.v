
`timescale 1ns/1ps

module mux_tb;
  // 32-bit instances (default WIDTH = 32)
  reg  [31:0] d0_32, d1_32, d2_32, d3_32;
  reg         sel2_32;
  reg  [1:0]  sel4_32;
  wire [31:0] y2_32, y4_32;

  // 5-bit instances (overridden WIDTH = 5)
  reg  [4:0]  d0_5, d1_5, d2_5, d3_5;
  reg         sel2_5;
  reg  [1:0]  sel4_5;
  wire [4:0]  y2_5, y4_5;

  mux2 u_mux2_32 (
    .d0(d0_32),
    .d1(d1_32),
    .sel(sel2_32),
    .y(y2_32)
  );

  mux4 u_mux4_32 (
    .d0(d0_32),
    .d1(d1_32),
    .d2(d2_32),
    .d3(d3_32),
    .sel(sel4_32),
    .y(y4_32)
  );

  mux2 #(.WIDTH(5)) u_mux2_5 (
    .d0(d0_5),
    .d1(d1_5),
    .sel(sel2_5),
    .y(y2_5)
  );

  mux4 #(.WIDTH(5)) u_mux4_5 (
    .d0(d0_5),
    .d1(d1_5),
    .d2(d2_5),
    .d3(d3_5),
    .sel(sel4_5),
    .y(y4_5)
  );

  initial begin
    
    $dumpfile("mux.vcd");
    $dumpvars(0, mux_tb);
    $monitor("t=%0t | sel2_32=%b y2_32=%h | sel4_32=%b y4_32=%h | sel2_5=%b y2_5=%b | sel4_5=%b y4_5=%b",
             $time, sel2_32, y2_32, sel4_32, y4_32, sel2_5, y2_5, sel4_5, y4_5);

    // Distinct data inputs so each selected port is unambiguously verified
    d0_32 = 32'h1111_0000;
    d1_32 = 32'h2222_1111;
    d2_32 = 32'h3333_2222;
    d3_32 = 32'h4444_3333;

    d0_5  = 5'b00001;
    d1_5  = 5'b00010;
    d2_5  = 5'b00100;
    d3_5  = 5'b01000;

    // Test 2-input muxes
    sel2_32 = 1'b0; sel2_5 = 1'b0; #10;
    sel2_32 = 1'b1; sel2_5 = 1'b1; #10;

    // Test 4-input muxes across all 4 select combinations
    sel4_32 = 2'b00; sel4_5 = 2'b00; #10;
    sel4_32 = 2'b01; sel4_5 = 2'b01; #10;
    sel4_32 = 2'b10; sel4_5 = 2'b10; #10;
    sel4_32 = 2'b11; sel4_5 = 2'b11; #10;

    // Change inputs mid-test to confirm combinational updates
    d2_32 = 32'hA5A5_5A5A;
    d2_5  = 5'b10101;
    sel4_32 = 2'b10; sel4_5 = 2'b10; #10;

    $finish;
  end
endmodule
