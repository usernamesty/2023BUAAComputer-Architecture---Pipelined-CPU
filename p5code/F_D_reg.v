module F_D_Reg(
	input clk,
	input reset,
	input stall,
	input [31:0]F_PC,
	input [31:0]F_instr,
	output reg [31:0]D_PC,
	output reg [31:0]D_instr
);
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

/*
wire D_instr;
wire [5:0]OpCode;
wire [4:0]rs_addr;
wire [4:0]rt_addr;
wire [4:0]rd_addr;
wire [5:0]Funct;
wire [25:0]imm26;
wire [15:0]imm16;

assign OpCode=D_instr[31:26];
assign rs_addr=D_instr[25:21];
assign rt_addr=D_instr[20:16];
assign rd_addr=D_instr[15:11];
assign Funct=D_instr[5:0];
assign imm26=D_instr[25:0];
assign imm16=D_instr[15:0];
*/
