`timescale 1ns/1ps
 module regfile (
    input wire clk,
    input wire rst,
    input wire [4:0] rs1_addr,
    input wire [4:0] rs2_addr,
    input wire [4:0] rd_addr,// 5 bit so that can locate 32 locations
    input wire [31:0] rd_data,
    input wire reg_write,//controls whether writing occurs
    output wire [31:0] rs1_data,
    output wire [31:0] rs2_data

 );
//creating array of register file
reg [31:0] regs [0:31];// the array name is regs and there are 32 registers of reg datatype of 32 bits in it
integer i; // to set loop counter to reset all registers

assign rs1_data = (rs1_addr == 5'd0) ? 32'd0 : regs[rs1_addr]; //x0 should always hold value 0, even if may have some garbage value unintentially the output value should always be 0
assign rs2_data = (rs2_addr == 5'd0) ? 32'd0 : regs[rs2_addr];//assign and not always cause reading is combinational and data changes as soon as the address changes, asynchronously
//sequential part of the design- the writing part
always @(posedge clk) begin
    if (rst) begin
        for (i=0; i<32; i=i+1)
            regs[i]<=32'd0;

    end
    else if (reg_write && (rd_addr !=5'd0)) begin// write only when enabled and never in x0 cause it's always supposed to be 0

        regs[rd_addr]<=rd_data;
    end
end

 endmodule
