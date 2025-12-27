`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:37:28 11/17/2023 
// Design Name: 
// Module Name:    IFU 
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
module IFU(
	input [31:0]NPC,
	input reset,
	input clk,
	input stall,
	output [31:0]Instr,
	output reg [31:0]PC,
	output [5:0]OpCode,
	output [4:0]rs,
	output [4:0]rt,
	output [4:0]rd,
	output [5:0]Funct,
	output [25:0]instr_index,
	output [15:0]offset_imm

);
reg [31:0]rom[0:4095];
wire [31:0]pc1;
initial
begin
	PC=32'h0000_3000;
	$readmemh("code.txt", rom);
end
always @(posedge clk)
begin
	if(reset==1)
	begin
		PC<=32'h0000_3000;
	end
	else if(!stall)
	begin
		PC<=NPC;
	end
end

assign pc1=(PC-32'h0000_3000);
assign Instr = rom[pc1[13:2]];
assign OpCode = rom[pc1[13:2]][31:26];
assign rs = rom[pc1[13:2]][25:21];
assign rt = rom[pc1[13:2]][20:16];
assign rd = rom[pc1[13:2]][15:11];
assign Funct = rom[pc1[13:2]][5:0];
assign instr_index = rom[pc1[13:2]][25:0];
assign offset_imm = rom[pc1[13:2]][15:0];
endmodule