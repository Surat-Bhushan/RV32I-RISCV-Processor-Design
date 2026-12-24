
 //generates control signal based on op code that enables differnt ckts to perform the operations needed
`timescale 1ns/1ps
`include "rv32i_defines.vh" //contains all the insturction code

module control_unit(
    input wire [6:0] opcode,
    output reg reg_write,//if 1 then enables register writing
    output reg [2:0] imm_src, //tells which imm format to generate
    output reg alu_src_a,//0 selects rs1 else PC
    output reg alu_src_b,//0 selects rs2 else imm_value
    output reg mem_write,//if 1 then write data into memory
    output reg mem_read,//if 1 then read data from mem
    output reg [1:0] result_src, // result_src controlls the write back mux that writes to rd. it controls whether rd gets alu result, or pc+4, or data read from memory
    /*
    result_src      Selected value	        Used for
    RES_ALU (00)	ALU result	            R-type, I-type, LUI, AUIPC
    RES_MEM (01)	Data read from memory	Load instructions
    RES_PC4 (10)	PC + 4	                JAL, JALR */

    output reg branch, //if 1 then its branch instruction
    output reg jump, //1 if jal inst, target calculated wrt pc value
    output reg jalr,//1 if jalr inst, target calculated wrt imm and rs value
    output reg [1:0] alu_op // alu decoder uses alu_op, fn3, fn7 to give direct cotrol signals
    //control_unit->alu_decoder->alu
);


always@(*) begin //control unit doesn't store any data, it's combinational

    /*safe defaults: behave as a NOP. Every output is defined on every path, so that previous state does not create confusion here.
    In RISC-V, NOP (No Operation) is a pseudo-instruction that advances the Program Counter (PC + 4) without changing any architectural registers or memory, 
    and it is encoded as addi x0, x0, 0 (0x00000013).*/

    reg_write =1'b0;
    imm_src =`IMM_I;
    alu_src_a=1'b0;
    alu_src_b=1'b0;
    mem_write=1'b0;
    mem_read=1'b0;
    result_src= `RES_ALU;//alu result as default write back location
    branch =1'b0;
    jump=1'b0;
    jalr=1'b0;
    alu_op =`ALUOP_ADD;//defualt alu operation is add

    //later if in any case some value not defined it gets the defualt value

    case(opcode)
        //in case there is rd, address goes directly to register's wr_addr port, and write back data (selected by result_src) goes to wr_data port s

        `OP_R: begin
            reg_write =1'b1;
            alu_src_a=1'b0;//means they are taking rs1
            alu_src_b=1'b0;//taking rs2
            result_src=`RES_ALU;
            alu_op=`ALUOP_FUNCT;
        end

        `OP_I: begin
            reg_write=1'b1;
            imm_src=`IMM_I;
            alu_src_a=1'b0;//taking rs1
            alu_src_b=1'b1;//taking imm
            result_src=`RES_ALU;
            alu_op=`ALUOP_FUNCT;
        end

        `OP_LOAD: begin
            reg_write=1'b1;//cause writing to register
            imm_src=`IMM_I;
            alu_src_a=1'b0;
            alu_src_b=1'b1;
            mem_read=1'b1;//shows that the processor is requesting data from memory because the current instruction is a load instruction
            // rn dmen implementation is combinational so mem_read doesn't tell the memory when to perform a read and update its output, it updates as soon as the address changes, in other times the CPU just ignores it
            //useful contrl signal out of the control unit to indicate that load is happening, in case want to include some module that needs this information
            result_src=`RES_MEM; //rs1+imm goes to memory as the address from data needs to load
            alu_op=`ALUOP_ADD;//rs1+imm needs addition operation
        end

        `OP_STORE: begin
            reg_write=1'b0;//writing to memory not register
            imm_src=`IMM_S;
            alu_src_a=1'b0;//taking rs1
            alu_src_b=1'b1;//taking imm
            mem_write=1'b1;//writing to memory at rs1+imm. rs2 goes directly from lsu which supplied data to store
            alu_op=`ALUOP_ADD;
        end

        `OP_BRANCH: begin
            reg_write=1'b0;
            imm_src=`IMM_B;
            alu_src_a=1'b0;
            alu_src_b=1'b0;
            //get rs1 and rs2 to compare to select branch type
            branch=1'b1;//pc_next in branch will do pc+imm to calculate branch target 
            alu_op=`ALUOP_ADD;
        end

        `OP_JAL: begin//jump and link
            reg_write=1'b1;
            imm_src=`IMM_J;
            result_src=`RES_PC4; //write-back mux selects PC + 4 as the value to write into the destination register (rd).
            jump=1'b1;//jump target is pc+imm. does not compare rs1 and rs2
            jalr=1'b0;
            alu_op=`ALUOP_ADD;
        end

        `OP_JALR: begin //jump and link register
            reg_write=1'b1;
            imm_src=`IMM_I;
            alu_src_a=1'b0;//rs1
            alu_src_b=1'b1;//imm. (rs1 +imm) & ~1 gives target
            result_src=`RES_PC4;//rd=pc+4
            jump=1'b1;
            jalr=1'b1;
            alu_op=`ALUOP_ADD;
        end

        `OP_LUI: begin//load upper immediate: writes imm to rd (register file)
            reg_write=1'b1;
            imm_src=`IMM_U;
            alu_src_b=1'b1;//imm
            result_src=`RES_ALU;
            alu_op=`ALUOP_PASSB; 
        
        end

        `OP_AUIPC: begin//add upper immediate: addes u type immediate to pc
            reg_write=1'b1;
            imm_src=`IMM_U;
            alu_src_a=1'b1;// PC
            alu_src_b=1'b1;// immediate
            result_src=`RES_ALU;
            alu_op=`ALUOP_ADD;// PC + imm
        end

        `OP_SYSTEM: begin//system level instructions like ECALL, EBREAK etc
            // Treated as NOP in this core: defaults already do this
            reg_write=1'b0;
        end

        `OP_FENCE: begin//memory ordering
            // Treated as NOP in this core: defaults already do this
            reg_write=1'b0;
        end

        default: begin
            // Unknown opcode -> NOP. Defaults already applied.
            reg_write=1'b0;
        end

    endcase

end

endmodule
