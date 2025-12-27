`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:49:20 11/17/2023 
// Design Name: 
// Module Name:    DM 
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
module DM(
	input clk,
	input reset,
	input MemWrite,
	input [31:0]wAddr,
	input [31:0]indata,
	input [31:0]pc,
	output [31:0]dm_outdata
	);
reg [31:0] dataMemory[0:3071];

integer i;

initial
begin
	for(i=0;i<3072;i=i+1)
	dataMemory[i]<=0;
end

always @(posedge clk)
begin
	if(reset==1)
	begin
		for(i=0;i<3072;i=i+1)
		dataMemory[i]<=0;
	end

	else 
	begin
		if(MemWrite==1)
		begin
			dataMemory[wAddr[13:2]]<=indata;
			$display("%d@%h: *%h <= %h",$time, pc, wAddr, indata);
		end
	end
end

assign dm_outdata = dataMemory[wAddr[13:2]];
endmodule