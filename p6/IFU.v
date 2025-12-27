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
	output reg [31:0]PC

);
reg [31:0]rom[0:4095];
wire [31:0]pc1;
initial
begin
	PC=32'h0000_3000;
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


endmodule
