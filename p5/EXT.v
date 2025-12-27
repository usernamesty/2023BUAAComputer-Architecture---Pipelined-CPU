`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:48:27 11/17/2023 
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
    input [15:0] imm16,
    input EXTOp,
    output [31:0] Signimm
    );

    assign Signimm = (EXTOp==0)? {{16{1'b0}},imm16[15:0]}:
						  {{16{imm16[15]}}, imm16[15:0]};
endmodule
