`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:50:10 12/02/2023 
// Design Name: 
// Module Name:    D_E_reg 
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
module D_E_reg(
    input clk,
    input reset,
    input En,
    input stall,

    input [31:0] D_PC,
    input [31:0] D_Instr,
    input [31:0] D_Signimm,
    input [31:0] D_rs_data,
    input [31:0] D_rt_data,
    input D_CMjump,
    input [4:0]D_RegWaddr,
    input [4:0]D_rt_addr,
    input [4:0]D_rs_addr,

    output reg [4:0]E_rs_addr,
    output reg [4:0]E_rt_addr,
    output reg [4:0] E_RegWaddr,
    output reg [31:0] E_PC,
    output reg [31:0] E_Instr,
    output reg [31:0] E_Signimm,
    output reg [31:0] E_rs_data,
    output reg [31:0] E_rt_data,
    output reg E_CMjump,

    //流水信号

    input [2:0]D_ALUOp,
	input [2:0]D_MemtoReg,
	input D_MemWrite,
	input D_ALUSrc,
	input D_RegWrite,
    input D_MDEN,
    input [3:0]D_MDUOp,
    input [2:0]D_BEOp,
    input [2:0]D_DEOp,
	//input D_jump_beq,

    output reg E_MDEN,
    output reg [3:0]E_MDUOp,
    output reg [2:0]E_BEOp,
    output reg [2:0]E_DEOp,
    output reg [2:0]E_ALUOp,
    output reg [2:0]E_MemtoReg,
	output reg E_MemWrite,
	output reg E_ALUSrc,
	output reg E_RegWrite,
	//output reg E_jump_beq

    input [2:0]D_Tnew,
    output reg [2:0]E_Tnew
);
initial
begin
	E_PC <= 32'd0;
            E_Instr <= 32'd0;
            E_rs_data <= 32'd0;
            E_rt_data <= 32'd0;
            E_Signimm <= 32'd0;
            E_CMjump <= 0;
            E_rs_addr<=0;
            E_rt_addr<=0;

            E_ALUOp<=0;
	        E_MemWrite<=0;
	        E_ALUSrc<=0;
	        E_RegWrite<=0;
            E_MemtoReg<=0;
	        //E_jump_beq<=0;
            E_RegWaddr<=0;
            E_Tnew<=0;
            E_MDEN<=0;
            E_MDUOp<=0;
            E_BEOp<=0;
            E_DEOp<=0;
end

always @(posedge clk) begin
        if(reset||stall) begin
            E_PC <= 32'd0;
            E_Instr <= 32'd0;
            E_rs_data <= 32'd0;
            E_rt_data <= 32'd0;
            E_Signimm <= 32'd0;
            E_CMjump <= 0;
            E_rs_addr<=0;
            E_rt_addr<=0;

            E_ALUOp<=0;
	        E_MemWrite<=0;
	        E_ALUSrc<=0;
	        E_RegWrite<=0;
            E_MemtoReg<=0;
            E_MDEN<=0;
            E_MDUOp<=0;
            E_BEOp<=0;
            E_DEOp<=0;
	        //E_jump_beq<=0;
            E_RegWaddr<=0;
            E_Tnew<=0;
        end else if(!stall) begin
            E_PC <= D_PC;
            E_Instr <= D_Instr;
            E_rs_data <= D_rs_data;
            E_rt_data <= D_rt_data;
            E_Signimm <= D_Signimm;
            E_CMjump <= D_CMjump;
            E_RegWaddr<=D_RegWaddr;
            E_rs_addr<=D_rs_addr;
            E_rt_addr<=D_rt_addr;

            //信号流水
            E_ALUOp<=D_ALUOp;
	        E_MemWrite<=D_MemWrite;
	        E_ALUSrc<=D_ALUSrc;
	        E_RegWrite<=D_RegWrite;
            E_MemtoReg<=D_MemtoReg;

            E_MDEN<=D_MDEN;
            E_MDUOp<=D_MDUOp;
            E_BEOp<=D_BEOp;
            E_DEOp<=D_DEOp;
	        //E_jump_beq<=D_jump_beq;
            if(D_Tnew>0)
            E_Tnew<=D_Tnew-1;
            else
            E_Tnew<=0;
        end
    end

endmodule
