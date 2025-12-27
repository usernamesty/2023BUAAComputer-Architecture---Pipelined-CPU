`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:51:18 12/02/2023 
// Design Name: 
// Module Name:    E_M_reg 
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
module E_M_reg(
    input clk,
    input reset,
    input En,

    input [31:0] E_PC,
    input [31:0] E_Instr,
    input [31:0] E_rt_data,
    input [31:0] E_Signimm,
    //input E_jump,
    input [31:0] E_ALUResult,
    input [4:0] E_RegWaddr,
    input [4:0] E_rt_addr,

    output reg [4:0] M_RegWaddr,
    output reg [31:0] M_PC,
    output reg [31:0] M_Instr, 
    output reg [31:0] M_rt_data,
    output reg [31:0] M_Signimm,
    //output reg M_jump,
    output reg [31:0] M_ALUResult,
    output reg [4:0] M_rt_addr,

     //流水信号
    //input [2:0]E_ALUOp,
	input [2:0]E_MemtoReg,
	input E_MemWrite,
	input E_RegWrite,
	input E_jump_beq,
    //output reg [2:0]M_ALUOp,
    output reg [2:0]M_MemtoReg,
	output reg M_MemWrite,
	output reg M_RegWrite,
	output reg M_jump_beq,

    input [2:0]E_Tnew,
    output reg [2:0]M_Tnew,

    input [31:0]E_MDUResult,
	output reg [31:0]M_MDUResult,
	input [2:0]E_DEOp,
	output reg [2:0]M_DEOp,
	input [2:0]E_BEOp,
	output reg [2:0]M_BEOp
    );
	 initial
	 begin
		M_PC <= 32'd0;
            M_Instr <= 32'd0;
            M_ALUResult <= 32'd0;
            M_rt_data <= 32'd0;
            M_Signimm <= 32'd0;
            //M_jump <= 0;
            M_RegWaddr<=0;

            M_MemtoReg<=0;
	        M_MemWrite<=0;
	        M_RegWrite<=0;
	        M_jump_beq<=0;
            M_rt_addr<=0;

            M_Tnew<=0;
            M_MDUResult<=0;
            M_DEOp<=0;
            M_BEOp<=3;
	 end

    always @(posedge clk) begin
        if(reset) begin
            M_PC <= 32'd0;
            M_Instr <= 32'd0;
            M_ALUResult <= 32'd0;
            M_rt_data <= 32'd0;
            M_Signimm <= 32'd0;
            //M_jump <= 0;
            M_RegWaddr<=0;

            M_MemtoReg<=0;
	        M_MemWrite<=0;
	        M_RegWrite<=0;
	        M_jump_beq<=0;
            M_rt_addr<=0;

            M_Tnew<=0;

            M_MDUResult<=0;
            M_DEOp<=0;
            M_BEOp<=3;
        end else if(En) begin
            M_PC <= E_PC;
            M_Instr <= E_Instr;
            M_ALUResult <= E_ALUResult;
            M_rt_data <= E_rt_data;
            M_Signimm <= E_Signimm;
            //M_jump <= E_jump;
            M_RegWaddr <= E_RegWaddr;
            M_rt_addr<=E_rt_addr;

            //信号流水
            M_MemtoReg<=E_MemtoReg;
	        M_MemWrite<=E_MemWrite;
	        M_RegWrite<=E_RegWrite;
	        M_jump_beq<=E_jump_beq;

            M_MDUResult<=E_MDUResult;
            M_DEOp<=E_DEOp;
            M_BEOp<=E_BEOp;

            if(E_Tnew>0)
            M_Tnew<=E_Tnew-1;
            else
            M_Tnew<=0;
        end
    end

endmodule


