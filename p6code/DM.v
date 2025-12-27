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
	input [2:0]loadOp,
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

assign dm_outdata = (loadOp==0)? dataMemory[wAddr[13:2]]:
					(loadOp==1 && wAddr[1:0]==0)? {{24{dataMemory[wAddr[13:2]][7]}},dataMemory[wAddr[13:2]][7:0]}:
					(loadOp==1 && wAddr[1:0]==1)? {{24{dataMemory[wAddr[13:2]][15]}},dataMemory[wAddr[13:2]][15:8]}:
					(loadOp==1 && wAddr[1:0]==2)? {{24{dataMemory[wAddr[13:2]][23]}},dataMemory[wAddr[13:2]][23:16]}:
					(loadOp==1 && wAddr[1:0]==3)? {{24{dataMemory[wAddr[13:2]][31]}},dataMemory[wAddr[13:2]][31:24]}:
					(loadOp==2 && wAddr[1]==0)? {{16{dataMemory[wAddr[13:2]][15]}},dataMemory[wAddr[13:2]][15:0]}:
					(loadOp==2 && wAddr[1]==1)? {{16{dataMemory[wAddr[13:2]][31]}},dataMemory[wAddr[13:2]][31:16]}:
												dataMemory[wAddr[13:2]]	;
endmodule