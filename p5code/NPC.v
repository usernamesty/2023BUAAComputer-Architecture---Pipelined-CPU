`include "def.v"
module NPC(
	input [31:0]D_PC,
    input [31:0]F_PC,
	input [2:0]NPCOp,
	input [25:0]D_imm26,
	input [31:0]rs,
	input D_if_beq,
	input [15:0]D_imm16,
	output [31:0]NPC

);
assign NPC = (NPCOp==`NPC_pc4)?F_PC+4:
			 (NPCOp==`NPC_beq && D_if_beq==1)?PC + 4 + {{14{D_imm16[15]}}, D_imm16, {2{1'b0}}}: //beq
			 (NPCOp==`NPC_jal)?{PC[31:28],D_imm26,{2{1'b0}}}: //jal
			 (NPCOp==`NPC_jr)?rs:F_PC+4;
endmodule