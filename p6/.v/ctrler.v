`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:06:12 12/03/2023 
// Design Name: 
// Module Name:    ctrler 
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
module ctrler(
	input [5:0]OpCode,
	input [5:0]Funct,
	input ifjalrr,
	output reg D_m,
	output reg [2:0]ALUOp,
	output reg [2:0]MemtoReg,
	output reg MemWrite,
	output reg ALUSrc,
	output reg [1:0]RegDst,
	output reg ExtOp,
	output reg RegWrite,
	output reg jump_beq,
	output reg [2:0]NPCOp,
	output reg [2:0]CMPOp,

	output reg [3:0]MDUOp,
	output reg MDEN,

	output reg [2:0]DEOp,
	output reg [2:0]BEOp,


	output reg [2:0]D_Tuse_rs,D_Tuse_rt,D_Tnew
);


initial
begin
	ALUOp=0;
	MemtoReg=0;
	MemWrite=0;
	ALUSrc=0;
	ExtOp=0;
	jump_beq=0;
	RegWrite=0;
	RegDst=0;
	NPCOp=0;
	CMPOp=0;
	D_Tuse_rs=0;
	D_Tuse_rt=0;
	D_Tnew=0;
	DEOp=0;
	BEOp=3;
	MDUOp=0;
	MDEN=0;
	D_m=0;
end
always @*
begin
	ALUOp=0;
	MemtoReg=0;
	MemWrite=0;
	ALUSrc=0;
	ExtOp=0;
	jump_beq=0;
	RegWrite=0;
	RegDst=0;
	NPCOp=0;
	CMPOp=0;
	D_Tuse_rs=0;
	D_Tuse_rt=0;
	D_Tnew=0;
	DEOp=0;
	BEOp=3;
	MDUOp=0;
	MDEN=0;
	D_m=0;
	if(OpCode==6'b000000 && Funct==6'b100000)	//add
	begin
		ALUOp=0;
		RegDst=1;
		RegWrite=1;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=1;
		D_Tnew=2;
	end
	else if(OpCode==6'b000000 && Funct==6'b100010)	//sub
	begin
		ALUOp=1;
		RegDst=1;
		RegWrite=1;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=1;
		D_Tnew=2;
	end
	else if(OpCode==6'b000000 && Funct==6'b101010)	//slt
	begin
		ALUOp=4;
		RegDst=1;
		RegWrite=1;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=1;
		D_Tnew=2;
	end
	else if(OpCode==6'b000000 && Funct==6'b101011)	//sltu
	begin
		ALUOp=5;
		RegDst=1;
		RegWrite=1;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=1;
		D_Tnew=2;
	end
	else if(OpCode==6'b000000 && Funct==6'b100101)	//or
	begin
		ALUOp=2;
		RegDst=1;
		RegWrite=1;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=1;
		D_Tnew=2;
	end
	else if(OpCode==6'b001101)	//ori
	begin
		ALUOp=2;
		ALUSrc=1;
		RegWrite=1;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=3;
		D_Tnew=2;
	end
	if(OpCode==6'b000000 && Funct==6'b100100)	//and
	begin
		ALUOp=6;
		RegDst=1;
		RegWrite=1;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=1;
		D_Tnew=2;
	end
	else if(OpCode==6'b001000)	//addi
	begin
		ALUOp=0;
		ALUSrc=1;
		RegWrite=1;
		ExtOp=1;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=3;
		D_Tnew=2;
	end
	else if(OpCode==6'b001100)	//andi
	begin
		ALUOp=6;
		ALUSrc=1;
		RegWrite=1;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=3;
		D_Tnew=2;
	end
	else if(OpCode==6'b100011)	//lw
	begin
		MemtoReg=1;
		ALUSrc=1;
		ExtOp=1;
		RegWrite=1;
		DEOp=0;
		BEOp=3;
		D_Tuse_rs=1;
		D_Tuse_rt=3;
		D_Tnew=3;
	end
	else if(OpCode==6'b100000)	//lb
	begin
		MemtoReg=1;
		ALUSrc=1;
		ExtOp=1;
		RegWrite=1;
		DEOp=1;
		BEOp=3;
		D_Tuse_rs=1;
		D_Tuse_rt=3;
		D_Tnew=3;
	end
	else if(OpCode==6'b100000)	//lh
	begin
		MemtoReg=1;
		ALUSrc=1;
		ExtOp=1;
		RegWrite=1;
		DEOp=2;
		BEOp=3;
		D_Tuse_rs=1;
		D_Tuse_rt=3;
		D_Tnew=3;
	end
	else if(OpCode==6'b101011)	//sw
	begin
		MemWrite=1;
		ALUSrc=1;
		ExtOp=1;
		CMPOp=1;
		BEOp=0;
		D_Tuse_rs=1;
		D_Tuse_rt=2;
		D_Tnew=0;
	end
	else if(OpCode==6'b101000)	//sb
	begin
		MemWrite=1;
		ALUSrc=1;
		ExtOp=1;
		CMPOp=1;
		BEOp=1;

		D_Tuse_rs=1;
		D_Tuse_rt=2;
		D_Tnew=0;
	end
	else if(OpCode==6'b101000)	//sh
	begin
		MemWrite=1;
		ALUSrc=1;
		ExtOp=1;
		CMPOp=1;
		BEOp=2;

		D_Tuse_rs=1;
		D_Tuse_rt=2;
		D_Tnew=0;
	end

	else if(OpCode==6'b000100)	//beq
	begin
		ExtOp=1;
		NPCOp=1;
		CMPOp=`CMP_beq;
		BEOp=3;
		D_Tuse_rs=0;
		D_Tuse_rt=0;
		D_Tnew=0;
	end
	else if(OpCode==6'b000101)	//bne
	begin
		ExtOp=1;
		NPCOp=4;
		CMPOp=`CMP_bne;
		BEOp=3;
		D_Tuse_rs=0;
		D_Tuse_rt=0;
		D_Tnew=0;
	end

	else if(OpCode==6'b001111)	//lui
	begin
		ALUSrc=1;
		RegWrite=1;
		ALUOp=3;
		BEOp=3;
		D_Tuse_rs=3;
		D_Tuse_rt=3;
		D_Tnew=2;
	end
	else if(OpCode==6'b000011) //jal
	begin
		NPCOp=2;
		RegDst=2;
		MemtoReg=2;
		RegWrite=1; 
		BEOp=3;
		D_Tuse_rs=3;
		D_Tuse_rt=3;
		D_Tnew=0;
	end
	else if(OpCode==0 && Funct==6'b001000) //jr
	begin
		NPCOp=3;
		BEOp=3;
		D_Tuse_rs=0;
		D_Tuse_rt=3;
		D_Tnew=0;
	end
	/*else if(OpCode==0 && Funct==6'b111111&&ifjalrr==1)
	begin
		NPCOp=3;
		RegDst=1;
		MemtoReg=2;
		RegWrite=1;
		D_Tuse_rs=0;
		D_Tuse_rt=3;
		D_Tnew=0;
	end*/

	else if(OpCode==0 && Funct==6'b011000) //mult
	begin
		MDUOp=`MDU_mult;
		MDEN=1;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=1;
		D_Tnew=2;
		D_m=1;
	end
	else if(OpCode==0 && Funct==6'b011001) //multu
	begin
		MDUOp=`MDU_multu;
		MDEN=1;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=1;
		D_Tnew=2;
		D_m=1;
	end
	else if(OpCode==0 && Funct==6'b011010) //div
	begin
		MDUOp=`MDU_div;
		MDEN=1;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=1;
		D_Tnew=2;
		D_m=1;
	end
	else if(OpCode==0 && Funct==6'b011011) //divu
	begin
		MDUOp=`MDU_divu;
		MDEN=1;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=1;
		D_Tnew=2;
		D_m=1;
	end

	else if(OpCode==0 && Funct==6'b010001) //mthi
	begin
		MDUOp=`MDU_mthi;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=3;
		D_Tnew=0;
		D_m=1;
	end
	else if(OpCode==0 && Funct==6'b010011) //mtlo
	begin
		MDUOp=`MDU_mtlo;
		BEOp=3;

		D_Tuse_rs=1;
		D_Tuse_rt=3;
		D_Tnew=0;
		D_m=1;
	end

	else if(OpCode==0 && Funct==6'b010000) //mfhi
	begin
		MDUOp=`MDU_mfhi;
		RegWrite=1;
		RegDst=1;
		MemtoReg=3;
		BEOp=3;

		D_Tuse_rs=3;
		D_Tuse_rt=3;
		D_Tnew=2;
		D_m=1;
	end
	else if(OpCode==0 && Funct==6'b010010) //mflo
	begin
		MDUOp=`MDU_mflo;
		RegWrite=1;
		RegDst=1;
		MemtoReg=3;
		BEOp=3;

		D_Tuse_rs=3;
		D_Tuse_rt=3;
		D_Tnew=2;
		D_m=1;
	end
end
endmodule