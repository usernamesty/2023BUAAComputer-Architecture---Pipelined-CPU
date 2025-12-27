`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:25:23 11/02/2023 
// Design Name: 
// Module Name:    EXT 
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
module EXT(
	input [15:0]imm,
	output [31:0]Signimm,
	input ExtOp
);
assign Signimm=(ExtOp==0)? {{16{1'b0}},imm[15:0]}:
						  {{16{imm[15]}}, imm[15:0]};
endmodule
