`timescale 1ns/1ps
module mux4 #(
  parameter WIDTH = 32
) (
  input  wire [WIDTH-1:0] d0,
  input  wire [WIDTH-1:0] d1,
  input  wire [WIDTH-1:0] d2,
  input  wire [WIDTH-1:0] d3,
  input  wire [1:0]       sel,
  output reg  [WIDTH-1:0] y//needs to be reg cause in always, if were ternaly, not needed
);
  always @(*) begin
    case (sel)
      2'b00: y = d0;
      2'b01: y = d1;
      2'b10: y = d2;
      2'b11: y = d3;
    endcase
  end

endmodule
/*with or without case statements, the same synthesis
s1=sel[0]
s2=sel[1]
y=sel[1]?(sel[0]?d3:d2):(sel[0]?d1:d0)
*/
//can use ternary for mux4 also
