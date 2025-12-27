`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:24:00 11/04/2023 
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
///////////////////////////////////////////////////////////////////
module NPC(
	input [31:0]PC,
	input [2:0]NPCOp,
	input [25:0]jal_imm,
	input [31:0]rs,
	input if_beq,
	input [15:0]imm,
	output [31:0]NPC

);
assign NPC = (NPCOp==0)?PC+4:
			 (NPCOp==1 && if_beq==1)?PC + 4 + {{14{imm[15]}}, imm, {2{1'b0}}}: //beq
			 (NPCOp==2)?{PC[31:28],jal_imm,{2{1'b0}}}: //jal
			 (NPCOp==3)?rs:PC+4;
endmodule
