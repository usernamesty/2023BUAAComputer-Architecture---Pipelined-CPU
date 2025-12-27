`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:21:09 11/19/2023 
// Design Name: 
// Module Name:    F_D_Reg 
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
module F_D_Reg(
	input clk,
	input reset,
	input stall,
	input [31:0]F_PC,
	input [31:0]F_instr,
	output reg [31:0]D_PC,
	output reg [31:0]D_instr
);
initial
begin
	D_instr<=0;
        D_PC<=0;
end
always @(posedge clk) 
begin
     if (reset) 
     begin
        D_instr<=0;
        D_PC<=0;
   	 end 
   	 else if(!stall) 
   	 begin
        D_instr<=F_instr;
        D_PC<=F_PC;
     end
end

endmodule