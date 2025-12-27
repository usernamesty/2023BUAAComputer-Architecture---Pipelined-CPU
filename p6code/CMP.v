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
	input [4:0]rs_addr,
	input [4:0]rd_addr,
    output D_beq_jump,
    output D_bne_jump,
	output ifjalrr
);

assign D_beq_jump=(CMPOp == `CMP_beq && rsData==rtData) ? 1 : 0 ; 
assign D_bne_jump=(CMPOp == `CMP_bne && rsData!=rtData) ? 1 : 0 ; 
//assign ifjalrr=(rs_addr!=rd_addr)?1:0;

endmodule
