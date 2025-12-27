`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:48:58 12/02/2023 
// Design Name: 
// Module Name:    CMP 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
`include "def.v"
module CMP(
    input [2:0] CMPOp,
    input [31:0] rsData,
    input [31:0] rtData,
    output jump
);

assign jump=(CMPOp == `CMP_beq && rsData==rtData) ? 1 : 0 ; 

endmodule
