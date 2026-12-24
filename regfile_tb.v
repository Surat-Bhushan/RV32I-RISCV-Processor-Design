//It instantiates the actual register-file module and applies different inputs to test it.
module register_tb;
reg clk;
reg rst;


reg [4:0] rs1_addr;
reg [4:0] rs2_addr;
reg [4:0] rd_addr;

reg [31:0] rd_data;
reg reg_write;

wire [31:0] rs1_data;
wire [31:0] rs2_data;

regfile uut (//unit under test, device under test (dut), can call anything
.clk(clk),//port_name of module(signal_name of test bench): mapping
.rst(rst),
.rs1_addr(rs1_addr),
.rs2_addr(rs2_addr),
.rd_addr(rd_addr),
.rd_data(rd_data),
.reg_write(reg_write),
.rs1_data(rs1_data),
.rs2_data(rs2_data)
);

initial begin// declaration of clock can be like this or like this: always #5 clk= ~clk; as previous
clk=0;
forever #5 clk=~clk;
end

initial begin

//Waveform generation
$dumpfile("register.vcd");
$dumpvars(0, register_tb);

//initial values
rst=1;
reg_write=0;
rs1_addr=0;
rs2_addr=0;
rd_addr=0;
rd_data=0;

repeat (2) @(posedge clk);//at two positive edges rst=1 peforms resetting, one would have been fine, conservative desgin choice
//delay to prevent race around condition
#1 rst=0;

//write 100 into register 5
//Because here DUT writes at posedge clk. By changing inputs at the negative edge, we give the inputs time to stabilize before the next positive edge.
@(negedge clk);
rd_addr=5;
rd_data=100;
reg_write=1;
@(posedge clk);#1;//added delay after dut performs operations to ensure that value is set before doing anything else like displaying output etc


//write 200 into the register 10
@(negedge clk);
rd_addr=10;
rd_data=200;
reg_write=1;
@(posedge clk);
#1;

//Disable writing
@(negedge clk);
reg_write=0;

//Read register 5 and register 10 simultaneously
//reading is asynchronous
rs1_addr=5;
rs2_addr=10;// three things happened at negative edge
#1;
$display("Read 1=%d, Read 2=%d", rs1_data, rs2_data);
//diff btw mointor and dispay- display prints values once whenever statement executes, monitor prints everytime any signal listed in it changes

//Question 2: Simultaneous reading and writing of x5
//Initially x5 contains 100. Now we write 250 while reading x5.

@(negedge clk);
rd_addr=5;//want to write at next posedge 250 to addr 5
rd_data=250;
rs1_addr=5;
reg_write=1;

#1;
$display("Read before clock edge=%d", rs1_data);

@(posedge clk);
#1;
$display("Read after clock edge=%d", rs1_data);

//Disable writing
@(negedge clk);
reg_write=0;

//Try to write 999 into register x0
@(negedge clk);
rd_addr=0;
rd_data=999;
reg_write=1;
@(posedge clk);
#1;

//read register x0
reg_write=0;
rs1_addr=0;
#1;
$display ("Register x0=%d", rs1_data);

//check reset clears register s=5
/* Wait for negative clock edge.
Assert reset.
Wait for positive clock edge.
Reset clears all 32 registers.
Deactivate reset.
Select x5.
Display its contents.
*/

@(negedge clk);
rst=1;
@(posedge clk);
#1;
rst=0;
rs1_addr=5;
#1;
$display("Register 5 after reset=%d",rs1_data);
$finish;
end
endmodule