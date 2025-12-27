`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:52:25 12/02/2023 
// Design Name: 
// Module Name:    M_W_reg 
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
module M_W_reg(
    input clk,
    input reset,
    input En,

    input [31:0] M_PC,
    input [31:0] M_Instr,
    input [31:0] M_ALUResult,
    input [31:0] M_DM_outdata,
    input M_jump,
    input [4:0]M_RegWaddr,
    input [31:0]M_MDUResult,

    output reg [31:0]W_MDUResult,
    output reg [4:0]W_RegWaddr,
    output reg [31:0] W_PC,
    output reg [31:0] W_Instr,
    output reg [31:0] W_ALUResult,
    output reg [31:0] W_DM_outdata,
    output reg W_jump,


	input [2:0]M_MemtoReg,
	//input M_MemWrite,
	
	input M_RegWrite,
	input M_jump_beq,

    //output reg [2:0]M_ALUOp,
	//output reg W_MemWrite,
	
	output reg W_RegWrite,
   output reg [2:0]W_MemtoReg,
	output reg W_jump_beq
	

    );
	 initial
	 begin
	  W_PC <= 32'd0;
        W_Instr <= 32'd0;
        W_ALUResult <= 32'd0;
        W_DM_outdata <= 32'd0;
        W_jump <= 0;
        W_RegWaddr <= 0;
        //W_MemWrite<=0;
	    
        W_MemtoReg<=0;
	    W_RegWrite<=0;
	    W_jump_beq<=0;
        W_MDUResult<=0;
	    
	 end

always @(posedge clk) 
begin
    if(reset) 
    begin
        W_PC <= 32'd0;
        W_Instr <= 32'd0;
        W_ALUResult <= 32'd0;
        W_DM_outdata <= 32'd0;
        W_jump <= 0;
        W_RegWaddr <= 0;
        //W_MemWrite<=0;
        W_MDUResult<=0;
	    
        W_MemtoReg<=0;
	    W_RegWrite<=0;
	    W_jump_beq<=0;
	    
    end 
    else if(En) 
    begin
        W_PC <= M_PC;
        W_Instr <= M_Instr;
        W_ALUResult <= M_ALUResult;
        W_DM_outdata <= M_DM_outdata;
        W_jump <= M_jump;
        W_RegWaddr <= M_RegWaddr;
        W_MDUResult<=M_MDUResult;

        W_MemtoReg<=M_MemtoReg;
	    W_RegWrite<=M_RegWrite;
	    W_jump_beq<=M_jump_beq;
	    
    end
end


endmodule
