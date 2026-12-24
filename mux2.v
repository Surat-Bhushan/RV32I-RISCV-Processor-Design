`timescale 1ns/1ps
module mux2 #(
  parameter WIDTH = 32
) (
  input  wire [WIDTH-1:0] d0,
  input  wire [WIDTH-1:0] d1,
  input  wire             sel,
  output wire [WIDTH-1:0] y // can be wire cause not in always
);
  assign y = sel ? d1 : d0;//assign is continuous assignemnt so changes whenever rhs changes, kinda like always block here
endmodule
