`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:39:26 11/17/2023 
// Design Name: 
// Module Name:    GRF 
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
module GRF(
	input [4:0]A1,
	input [4:0]A2,
	input [4:0]A3,
	input clk,
	input reset,
	input we,
	input [31:0]WD,
	input [31:0]WPC,
	//input [2:0]NPCOp,
	output [31:0]out1,
	output [31:0]out2
);
reg [31:0]grf_reg [31:0];
integer i;
wire [4:0] j=5'b11111;
initial
begin
	for(i=0;i<32;i=i+1)
	grf_reg[i]<=0;
end
always @(posedge clk)
begin
	if(reset==1)
	begin
		for(i=0;i<32;i=i+1)
		grf_reg[i]<=0;
	end
	else
	begin
		if(we==1 && A3!=0)
		begin
			grf_reg[A3[4:0]]<=WD[31:0];
			 $display("%d@%h: $%d <= %h",$time, WPC, A3, WD);
		end
		/*if(NPCOp==2)
		begin
			grf_reg[31]<=WPC+4;
			$display("%d@%h: $%d <= %h",$time, WPC,j, WPC+4);
		end*/
		grf_reg[0]<=0;
	end
end

assign out1=(A1==0)?0:
			(A3==A1&&A1!=0&&we==1)?WD:grf_reg[A1];
assign out2=(A2==0)?0:
			(A3==A2&&A2!=0&&we==1)?WD:grf_reg[A2];
endmodule


