`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:12:53 11/04/2023 
// Design Name: 
// Module Name:    mips 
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
module mips(
	input clk,
	input reset
);
	wire [31:0]npc,pc;
	wire [5:0]OpCode,Funct;
	wire [4:0]rs,rt,rd;
	wire [15:0]imm_initial;
	wire [25:0]imm_26;
	IFU ifu1(
	.NPC(npc),
	.reset(reset),
	.clk(clk),
	.PCNext(pc),
	.OpCode(OpCode),
	.Funct(Funct), 
	.rs(rs), //25:21
	.rt(rt), //20:16
	.rd(rd), //15:11
	.offset_imm(imm_initial), //15:0
	.instr_index(imm_26) //25:0
	)	;
wire [31:0]ALUResult,dm_outdata,RD1,RD2;
	wire [2:0]NPCOp;
	wire if_beq;
	NPC npc1(
	.PC(pc),
	.NPCOp(NPCOp),
	.jal_imm(imm_26),
	.if_beq(if_beq),
	.imm(imm_initial),
	.NPC(npc),
	.rs(RD1)
	);

	wire [2:0]ALUOp;
	wire MemToReg;
	wire MemWrite;
	wire ALUSrc;
	wire RegDst;
	wire ExtOp;
	wire RegWrite;

	controller ctrl1(
	.OpCode(OpCode),
	.Funct(Funct),
	.ALUOp(ALUOp),
	.MemtoReg(MemToReg),
	.MemWrite(MemWrite),
	.ALUSrc(ALUSrc),
	.RegDst(RegDst),
	.ExtOp(ExtOp),
	.RegWrite(RegWrite),
	.beqbranch(beqbranch),
	.NPCOp(NPCOp)
	);



	GRF grf1(
	.A1(rs),
	.A2(rt),
	.A3((RegDst==0)?rt:rd),//address
	.clk(clk),
	.reset(reset),
	.we(RegWrite),
	.WPC(pc),
	.WD((MemToReg==0)?ALUResult:dm_outdata),
	.NPCOp(NPCOp),
	.out1(RD1),
	.out2(RD2)
	);

	wire [31:0]Signimm;
	ALU1 alu1(
	.ALUOp(ALUOp),
	.RD1(RD1),
	.RD2((ALUSrc==0)?RD2:Signimm),
	.ALUResult(ALUResult),
	.if_beq(if_beq)
	);

	EXT ext1(
	.imm(imm_initial),
	.ExtOp(ExtOp),
	.Signimm(Signimm)
	);

	dm dm1(
	.clk(clk),
	.reset(reset),
	.MemWrite(MemWrite),
	.wAddr(ALUResult),
	.indata(RD2),
	.pc(pc),
	.dm_outdata(dm_outdata)
	);
endmodule