
//It has two operations-
//Store: Prepare data from a register to be written into memory.
//Load: Extract data from memory and format it before writing it into a register.
/*Store side. Given store_data (the full 32-bit rs2_data), funct3, and addr_lsb, produce mem_wdata with the data shifted into the correct byte lane, and wstrb with the correct byte
enables.
Load side. Given mem_rdata (the full aligned word from dmem), funct3, and addr_lsb, extract the correct bytes and extend to 32 bits.
The processor works with 32-bit registers, but RISC-V supports memory operations of different sizes:
- Byte = 8 bits, - Halfword = 16 bits, - Word = 32 bits
LSU makes sure that the correct number of bytes is written to or extracted from memory.*/

 
`timescale 1ns/1ps
// lsu.v - load/store alignment and extension unit
`include "rv32i_defines.vh"
//we select the 32 bit memory location to write out data? is that only when the data is 32 bit and if it's smaller we would need to specify wstrb also?
module lsu (
    // INPUTS
    input  wire [1:0]  addr_lsb,   // Lower 2 bits of the calculated memory address. Selects the byte/halfword position within a 32-bit word.?
    input  wire [2:0]  funct3,     // Identifies the load/store instruction type: SB, SH, SW, LB, LH, LW, LBU or LHU.
    input  wire [31:0] store_data, // 32-bit data from rs2 register. This is the data that needs to be stored in memory.
    input  wire [31:0] mem_rdata,  // 32-bit word received from data memory during a load operation.
    input  wire        mem_write,  // Enables the store operation. 1 means store; 0 means no memory write.

    // OUTPUTS
    output reg  [31:0] mem_wdata,  // 32-bit data sent to data memory for writing.
    output reg  [3:0]  wstrb,      // Write strobe: each bit enables one byte lane of the 32-bit memory word.
    output reg  [31:0] load_data   // Formatted load result sent towards the register file.
);

    // ----------------- store side -----------------
    // This always block implements combinational logic for store instructions.
    // Whenever an input used in this block changes, its outputs are recalculated.
    always @(*) begin
        // Default assignments. If no valid store is performed, no byte should be written.
        mem_wdata = store_data;
        wstrb     = 4'b0000;//disables writing to any byte of the 4 byte word of memory

        // Only prepare an active memory write when mem_write is high.
        if (mem_write) begin
            case (funct3) // Select the store operation based on funct3.

                3'b000: begin // SB (Store Byte)
                    // Take the lowest 8 bits of store_data and replicate them four times.
                    // Example: store_data[7:0] = AB -> mem_wdata = ABABABAB.
                    // Replication is used because wstrb enables only the required byte lane.
                    mem_wdata = {4{store_data[7:0]}};

                    // Select which byte lane should be written using the lower address bits.
                    case (addr_lsb)
                        2'b00: wstrb = 4'b0001; // Enable byte lane 0: bits [7:0].
                        2'b01: wstrb = 4'b0010; // Enable byte lane 1: bits [15:8].
                        2'b10: wstrb = 4'b0100; // Enable byte lane 2: bits [23:16].
                        2'b11: wstrb = 4'b1000; // Enable byte lane 3: bits [31:24].
                    endcase
                end

                3'b001: begin // SH (Store Halfword)
                    // Take the lowest 16 bits and replicate them twice to make 32 bits.
                    // Example: store_data[15:0] = 56AB -> mem_wdata = 56AB56AB.
                    mem_wdata = {2{store_data[15:0]}};

                    // addr_lsb[1] selects the lower or upper half of the 32-bit word.
                    // If bit 1 is 0, enable lower two byte lanes (0011).
                    // If bit 1 is 1, enable upper two byte lanes (1100).
                    // ? : is the ternary operator: condition ? value_if_true : value_if_false.
                    wstrb = addr_lsb[1] ? 4'b1100 : 4'b0011;
                end

                3'b010: begin // SW (Store Word)
                    // A full 32-bit word is stored, so no replication or selection is needed.
                    mem_wdata = store_data;

                    // Enable all four byte lanes.
                    wstrb = 4'b1111;
                end

                default: begin
                    // Unsupported store funct3: keep write strobes at zero.
                    // This prevents an unintended memory write.
                    mem_wdata = store_data;
                    wstrb     = 4'b0000;
                end
            endcase
        end
    end

    // ----------------- load side -----------------

    // Temporary variables used to extract a byte or halfword from mem_rdata.
    // reg is used because these variables are assigned inside an always block.
    // This does not mean they are physical flip-flops; the logic here is combinational.
    reg [7:0]  byte_sel; // Holds the selected 8-bit byte.
    reg [15:0] half_sel; // Holds the selected 16-bit halfword.

    // This always block implements combinational logic for load instructions.
    always @(*) begin

        // Select one byte from the 32-bit word returned by data memory.
        // addr_lsb identifies which byte position is required.
        case (addr_lsb)
            2'b00: byte_sel = mem_rdata[7:0];   // Byte 0: lowest 8 bits.
            2'b01: byte_sel = mem_rdata[15:8];  // Byte 1.
            2'b10: byte_sel = mem_rdata[23:16]; // Byte 2.
            2'b11: byte_sel = mem_rdata[31:24]; // Byte 3: highest 8 bits.
        endcase

        // Select one halfword (16 bits) from the 32-bit memory word.
        // addr_lsb[1] = 0 -> lower halfword [15:0].
        // addr_lsb[1] = 1 -> upper halfword [31:16].
        half_sel = addr_lsb[1] ? mem_rdata[31:16] : mem_rdata[15:0];

        // Select the load operation using funct3 and format the result as 32 bits.
        case (funct3)

            3'b000: load_data = {{24{byte_sel[7]}}, byte_sel};   // LB: Load Byte (signed).
            // Repeat the byte's sign bit 24 times, then append the original 8-bit byte.
            // This is sign extension: a negative byte remains negative when represented in 32 bits.

            3'b001: load_data = {{16{half_sel[15]}}, half_sel}; // LH: Load Halfword (signed).
            // Repeat the halfword's sign bit 16 times, then append the original 16 bits.
            // This is sign extension from 16 bits to 32 bits.

            3'b010: load_data = mem_rdata;                       // LW: Load Word.
            // The complete 32-bit word is already available, so no extension is required.

            3'b100: load_data = {24'd0, byte_sel};               // LBU: Load Byte Unsigned.
            // Append 24 zeros to the selected 8-bit byte.
            // This is zero extension.

            3'b101: load_data = {16'd0, half_sel};               // LHU: Load Halfword Unsigned.
            // Append 16 zeros to the selected 16-bit halfword.
            // This is zero extension.

            default: load_data = mem_rdata;
            // Default output for unsupported load funct3 values.
        endcase
    end

endmodule
