`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:14:47 11/03/2023 
// Design Name: 
// Module Name:    controller 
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
module controller(
	input [5:0]OpCode,
	input [5:0]Funct,
	output reg [2:0]ALUOp,
	output reg MemtoReg,
	output reg MemWrite,
	output reg ALUSrc,
	output reg RegDst,
	output reg ExtOp,
	output reg RegWrite,
	output reg beqbranch,
	output reg [2:0]NPCOp
);

initial
begin
	ALUOp=0;
	MemtoReg=0;
	MemWrite=0;
	ALUSrc=0;
	ExtOp=0;
	beqbranch=0;
	RegWrite=0;
	RegDst=0;
	NPCOp=0;
end
always @*
begin
	ALUOp=0;
	MemtoReg=0;
	MemWrite=0;
	ALUSrc=0;
	ExtOp=0;
	beqbranch=0;
	RegWrite=0;
	RegDst=0;
	NPCOp=0;
	if(OpCode==6'b000000 && Funct==6'b100000)	//add
	begin
		ALUOp=0;
		RegDst=1;
		RegWrite=1;
	end
	else if(OpCode==6'b000000 && Funct==6'b100010)	//sub
	begin
		ALUOp=1;
		RegDst=1;
		RegWrite=1;
	end
	else if(OpCode==6'b001101)	//ori
	begin
		ALUOp=2;
		ALUSrc=1;
		RegWrite=1;
	end
	else if(OpCode==6'b100011)	//lw
	begin
		MemtoReg=1;
		ALUSrc=1;
		ExtOp=1;
		RegWrite=1;
	end
	else if(OpCode==6'b101011)	//sw
	begin
		MemWrite=1;
		ALUSrc=1;
		ExtOp=1;
	end
	else if(OpCode==6'b000100)	//beq
	begin
		ExtOp=1;
		beqbranch=1;
		NPCOp=1;
	end
	else if(OpCode==6'b001111)	//lui
	begin
		ALUSrc=1;
		RegWrite=1;
		ALUOp=3;
	end
	else if(OpCode==6'b000011) //jal
	begin
		NPCOp=2;
	end
	else if(OpCode==0 && Funct==6'b001000) //jr
	begin
		NPCOp=3;
	end
end
endmodule