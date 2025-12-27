`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:47:35 11/17/2023 
// Design Name: 
// Module Name:    ALU 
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
module ALU(
	input [2:0]ALUOp,
	input [31:0]RD1,
	input [31:0]RD2,
	output reg [31:0]ALUResult
);
always @(*) 
begin
    case(ALUOp)
        `ALU_add: ALUResult = RD1+RD2;
        `ALU_sub: ALUResult = RD1-RD2;
        `ALU_or:  ALUResult = RD1|RD2;
        `ALU_lui: ALUResult = {RD2[15:0],{16{1'b0}}};
        `ALU_slt: ALUResult = ($signed(RD1)<$signed(RD2))? 1:0;
        `ALU_sltu:ALUResult = (RD1<RD2)? 1:0;
		  `ALU_and:ALUResult = RD1&RD2;
        default: ALUResult = 32'd0;
    endcase
end

/*assign ALUResult = (ALUOp==0)? RD1+RD2:
				   (ALUOp==1)? RD1-RD2:
				   (ALUOp==2)? RD1|RD2:
				   (ALUOp==3)?{RD2[15:0],{16{1'b0}}}:RD1+RD2;
assign if_beq= (RD1==RD2)? 1:0;
*/
endmodule


