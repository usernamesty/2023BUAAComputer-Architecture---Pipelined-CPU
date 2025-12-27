`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:38:46 11/17/2023 
// Design Name: 
// Module Name:    NPC 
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
module NPC(
	input [31:0]D_PC,
    input [31:0]F_PC,
	input [2:0]NPCOp,
	input [25:0]D_imm26,
	input [31:0]rs,
	input D_if_beq,
	input D_if_bne,
	input [15:0]D_imm16,
	output [31:0]NPC

);
assign NPC = (NPCOp==`NPC_pc4)?F_PC+4:
			 (NPCOp==`NPC_beq && D_if_beq==1)?D_PC + 4 + {{14{D_imm16[15]}}, D_imm16, {2{1'b0}}}: //beq
			 (NPCOp==`NPC_bne && D_if_bne==1)?D_PC + 4 + {{14{D_imm16[15]}}, D_imm16, {2{1'b0}}}: //bne
			 (NPCOp==`NPC_jal)?{D_PC[31:28],D_imm26,{2{1'b0}}}: //jal
			 (NPCOp==`NPC_jr)?rs:F_PC+4;
endmodule
