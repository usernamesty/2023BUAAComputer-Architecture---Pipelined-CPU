`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:15:31 11/02/2023 
// Design Name: 
// Module Name:    ALU1 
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
module ALU1(
	input [2:0]ALUOp,
	input [31:0]RD1,
	input [31:0]RD2,
	output [31:0]ALUResult,
	output if_beq
);
assign ALUResult = (ALUOp==0)? RD1+RD2:
				   (ALUOp==1)? RD1-RD2:
				   (ALUOp==2)? RD1|RD2:
				   {RD2[15:0],{16{1'b0}}};
assign if_beq= (RD1==RD2)? 1:0;
endmodule
