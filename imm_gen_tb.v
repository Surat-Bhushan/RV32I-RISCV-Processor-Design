
`include "rv32i_defines.vh"

module imm_gen_tb;

// Testbench inputs
reg [31:0] instr;
reg [2:0] imm_src;

// Testbench output
wire [31:0] imm_out;

// Instantiate DUT
imm_gen uut (
.instr(instr),
.imm_src(imm_src),
.imm_out(imm_out)
);

initial begin

$dumpfile("imm_gen.vcd");//to generate waveform in gtkwave  
$dumpvars(0, imm_gen_tb);


// Test 1: I-type positive immediate (+5)
instr = 32'h00500093;
imm_src = `IMM_I;
#10;
$display("Test 1: I-type +5  | Output = %h", imm_out);
if (imm_out !== 32'h00000005)
$display("FAILED");
else
$display("PASSED");

// Test 2: I-type negative immediate (-1)
instr = 32'hFFF00093;
imm_src = `IMM_I;
#10;
$display("Test 2: I-type -1  | Output = %h", imm_out);
if (imm_out !== 32'hFFFFFFFF)
$display("FAILED");
else
$display("PASSED");

// Test 3: S-type positive immediate (+10)
instr = 32'b0;
instr[31:25] = 7'b0000000;
instr[11:7] = 5'b01010;
imm_src = `IMM_S;
#10;
$display("Test 3: S-type +10 | Output = %h", imm_out);
if (imm_out !== 32'h0000000A)
$display("FAILED");
else
$display("PASSED");

// Test 4: S-type negative immediate (-4)
instr = 32'b0;
instr[31:25] = 7'b1111111;
instr[11:7] = 5'b11100;
imm_src = `IMM_S;
#10;
$display("Test 4: S-type -4  | Output = %h", imm_out);
if (imm_out !== 32'hFFFFFFFC)
$display("FAILED");
else
$display("PASSED");

// Test 5: B-type immediate (-8)
instr = 32'hFE008CE3;
imm_src = `IMM_B;
#10;
$display("Test 5: B-type -8  | Output = %h", imm_out);
if (imm_out !== 32'hFFFFFFF8)
$display("FAILED");
else
$display("PASSED");

// Test 6: B-type immediate (+8)
instr = 32'b0;
instr[7] = 1'b0;
instr[30:25] = 6'b000000;
instr[11:8] = 4'b0100;
instr[31] = 1'b0;
imm_src = `IMM_B;
#10;
$display("Test 6: B-type +8  | Output = %h", imm_out);
if (imm_out !== 32'h00000008)
$display("FAILED");
else
$display("PASSED");

// Test 7: U-type immediate
instr = 32'h12345037;
imm_src = `IMM_U;
#10;
$display("Test 7: U-type     | Output = %h", imm_out);
if (imm_out !== 32'h12345000)
$display("FAILED");
else
$display("PASSED");

// Test 8: U-type with sign bit set
instr = 32'h80000037;
imm_src = `IMM_U;
#10;
$display("Test 8: U-type negative | Output = %h", imm_out);
if (imm_out !== 32'h80000000)
$display("FAILED");
else
$display("PASSED");

// Test 9: J-type immediate (+8)
instr = 32'h008000EF;
imm_src = `IMM_J;
#10;
$display("Test 9: J-type +8  | Output = %h", imm_out);
if (imm_out !== 32'h00000008)
$display("FAILED");
else
$display("PASSED");

// Test 10: J-type immediate (-8)
instr = 32'hFFDFF0EF;
imm_src = `IMM_J;
#10;
$display("Test 10: J-type -8 | Output = %h", imm_out);
if (imm_out !== 32'hFFFFFFF8)
$display("FAILED");
else
$display("PASSED");

// Test 11: Required instruction 32'hFE008CE3
instr = 32'hFE008CE3;
imm_src = `IMM_B;
#10;
$display("Test 11: Required instruction | Output = %h", imm_out);
if (imm_out !== 32'hFFFFFFF8)
$display("FAILED");
else
$display("PASSED");

// Test 12: Invalid selector
instr = 32'h00500093;
imm_src = 3'b111;
#10;
$display("Test 12: Invalid   | Output = %h", imm_out);
if (imm_out !== 32'h00000000)
$display("FAILED");
else
$display("PASSED");

$finish;

end

endmodule
