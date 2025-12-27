`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:53:12 12/02/2023 
// Design Name: 
// Module Name:    mips 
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
module mips(
	input clk,
	input reset,

	output [31:0] i_inst_addr,
    input [31:0] i_inst_rdata,

    output [31:0] m_data_addr,
    output [31:0] m_data_wdata,
    output [3:0] m_data_byteen,
    input [31:0] m_data_rdata,
    output [31:0] m_inst_addr, 

    output w_grf_we,
    output [4:0] w_grf_addr,
    output [31:0] w_grf_wdata,

    output [31:0] w_inst_addr
);
	//**********  Stage_F  **********//
	wire stall;
	wire [31:0]npc;
	wire [31:0] F_PC, F_Instr;
    wire [31:0] D_PC, D_Instr;
    wire [31:0] E_PC, E_Instr;
    wire [31:0] M_PC, M_Instr;
    wire [31:0] W_PC, W_Instr;
	wire [31:0] E_GRFWD,M_GRFWD,W_GRFWD;
	IFU F_ifu(
	.NPC(npc),
	.reset(reset),
	.clk(clk),
	.stall(stall),
	.PC(F_PC)
	//.Instr(F_Instr)
	)	;
	assign i_inst_addr = F_PC;
    assign F_Instr = i_inst_rdata;

	//**********  FD  **********//
	F_D_Reg FD_reg(
		.clk(clk),
		.reset(reset),
		.stall(stall),

		.F_PC(F_PC),
		.F_instr(F_Instr),	//input

		.D_PC(D_PC),
		.D_instr(D_Instr)	//output
	);
	//**********  FD  **********//
	wire[31:0] D_FWD_rs_data, D_FWD_rt_data;

	//**********  Stage_D  **********//
	wire [31:0]E_ALUResult,M_ALUResult,W_ALUResult;
	wire [31:0]D_rs_data,E_rs_data,M_rs_data;
	wire [31:0]D_rt_data,E_rt_data,M_rt_data;

	wire [5:0]OpCode;
	wire [4:0]D_rs_addr,E_rs_addr,M_rs_addr;
	wire [4:0]D_rt_addr,E_rt_addr,M_rt_addr;
	wire [4:0]rd_addr;
	wire [5:0]Funct;
	wire [25:0]D_imm26;
	wire [15:0]D_imm16;
	wire D_beq_jump,E_jump,M_jump,W_jump,D_bne_jump;

	assign OpCode=D_Instr[31:26];
	assign D_rs_addr=D_Instr[25:21];
	assign D_rt_addr=D_Instr[20:16];
	assign rd_addr=D_Instr[15:11];
	assign Funct=D_Instr[5:0];
	assign D_imm26=D_Instr[25:0];
	assign D_imm16=D_Instr[15:0];// Instr拆解

	wire [31:0]M_DMRD,W_dm_outdata;
	wire [2:0]D_NPCOp;

	NPC D_npc1(
	.F_PC(F_PC),
	.D_PC(D_PC),
	.NPCOp(D_NPCOp),
	.D_imm26(D_imm26),
	.D_if_beq(D_beq_jump),
	.D_if_bne(D_bne_jump),
	.D_imm16(D_imm16),
	.NPC(npc),
	.rs(D_FWD_rs_data)
	);

	wire [2:0]D_ALUOp,E_ALUOp;
	wire [3:0]D_MDUOp,E_MDUOp;
	wire [2:0]D_DEOp,E_DEOp,M_DEOp;
	wire [2:0]D_BEOp,E_BEOp,M_BEOp;
	wire D_MDEN,E_MDEN;
	wire [2:0]D_MemtoReg,E_MemtoReg,M_MemtoReg,W_MemtoReg;
	wire D_MemWrite,E_MemWrite,M_MemWrite,W_MemWrite;
	wire D_ALUSrc,E_ALUSrc;
	wire [1:0]D_RegDst;
	wire D_ExtOp;
	wire D_RegWrite,E_RegWrite,M_RegWrite,W_RegWrite;
	wire [2:0]CMPOp;
	wire E_MDU_Busy;
	wire ifjalrr,D_m;

	wire [2:0]D_Tuse_rs,D_Tuse_rt,D_Tnew,E_Tnew,M_Tnew;
	ctrler D_ctrl1(
	.OpCode(OpCode),
	.Funct(Funct),
	.ALUOp(D_ALUOp),
	//.ifjalrr(ifjalrr),
	.MemtoReg(D_MemtoReg),
	.MemWrite(D_MemWrite),
	.ALUSrc(D_ALUSrc),
	.RegDst(D_RegDst),
	.ExtOp(D_ExtOp),
	.RegWrite(D_RegWrite),
	//.jump_beq(D_jump),
	.NPCOp(D_NPCOp),
	.CMPOp(CMPOp),
	.DEOp(D_DEOp),
	.BEOp(D_BEOp),
	.MDEN(D_MDEN),
	.MDUOp(D_MDUOp),
	.D_m(D_m),
	.D_Tuse_rs(D_Tuse_rs),
	.D_Tuse_rt(D_Tuse_rt),
	.D_Tnew(D_Tnew)
	);

	wire [31:0]D_Signimm,E_Signimm,M_Signimm;
	EXT D_ext1(
	.imm16(D_imm16),
	.EXTOp(D_ExtOp),
	.Signimm(D_Signimm)
	);

	wire [4:0]D_RegWaddr,E_RegWaddr,M_RegWaddr,W_RegWaddr;
	assign D_RegWaddr = (D_RegDst==0)?D_rt_addr:
						(D_RegDst==1)?rd_addr:31;

	assign D_FWD_rs_data = (D_rs_addr == 0) ? 0 :
                           (D_rs_addr == E_RegWaddr && E_RegWrite && E_Tnew==0) ? E_GRFWD :
                           (D_rs_addr == M_RegWaddr&&M_RegWrite && M_Tnew==0) ? M_GRFWD :
                           D_rs_data;
    
    assign D_FWD_rt_data = (D_rt_addr == 0) ? 0 :
                           (D_rt_addr == E_RegWaddr && E_RegWrite && E_Tnew==0) ? E_GRFWD :
                           (D_rt_addr == M_RegWaddr && M_RegWrite && M_Tnew==0) ? M_GRFWD :
                           D_rt_data;

	GRF grf1(
	.A1(D_rs_addr),
	.A2(D_rt_addr),
	.A3(W_RegWaddr),
	.clk(clk),
	.reset(reset),
	.we(W_RegWrite),
	.WPC(W_PC),
	.WD(W_GRFWD),
	//.NPCOp(NPCOp),
	.out1(D_rs_data),
	.out2(D_rt_data)
	);

	CMP D_cmp(
		.CMPOp(CMPOp),
		.rsData(D_FWD_rs_data),
		.rtData(D_FWD_rt_data),
		.D_beq_jump(D_beq_jump),
		.D_bne_jump(D_bne_jump),
		.rs_addr(D_rs_addr),
		.rd_addr(rd_addr)
		//.ifjalrr(ifjalrr)
	);
	
	wire E_stall_rs = (E_RegWaddr == D_rs_addr && D_rs_addr != 0) && (E_Tnew > D_Tuse_rs);
    wire E_stall_rt = (E_RegWaddr == D_rt_addr && D_rt_addr != 0) && (E_Tnew > D_Tuse_rt);

    wire M_stall_rs = (M_RegWaddr == D_rs_addr && D_rs_addr != 0) && (M_Tnew > D_Tuse_rs);
    wire M_stall_rt = (M_RegWaddr == D_rt_addr && D_rt_addr != 0) && (M_Tnew > D_Tuse_rt);

	wire E_stall_mdu = ((D_m==1) && (E_MDU_Busy | E_MDEN));

    assign stall = E_stall_rs | E_stall_rt | M_stall_rs | M_stall_rt | E_stall_mdu;

	//**********  DE  **********//
	D_E_reg DE_reg(
		.clk(clk),
		.reset(reset),
		.stall(stall),

		.D_PC(D_PC),
    	.D_Instr(D_Instr),
    	.D_Signimm(D_Signimm),
    	.D_rs_data(D_FWD_rs_data),
    	.D_rt_data(D_FWD_rt_data),
    	.D_CMjump(D_jump),
    	.D_RegWaddr(D_RegWaddr),
		.D_rs_addr(D_rs_addr),
		.D_rt_addr(D_rt_addr),//input 

		.E_RegWaddr(E_RegWaddr),
    	.E_PC(E_PC),
    	.E_Instr(E_Instr),
    	.E_Signimm(E_Signimm),
    	.E_rs_data(E_rs_data),
    	.E_rt_data(E_rt_data),
		.E_rs_addr(E_rs_addr),
		.E_rt_addr(E_rt_addr),
    	.E_CMjump(E_jump),


		.D_ALUOp(D_ALUOp),
		.D_MemtoReg(D_MemtoReg),
		.D_MemWrite(D_MemWrite),
		.D_ALUSrc(D_ALUSrc),
		.D_RegWrite(D_RegWrite),

		.D_DEOp(D_DEOp),
		.D_BEOp(D_BEOp),
		.D_MDEN(D_MDEN),
		.D_MDUOp(D_MDUOp),
		//input D_jump_beq,

		.E_DEOp(E_DEOp),
		.E_BEOp(E_BEOp),
		.E_MDEN(E_MDEN),
		.E_MDUOp(E_MDUOp),
    	.E_ALUOp(E_ALUOp),
		.E_MemWrite(E_MemWrite),
		.E_ALUSrc(E_ALUSrc),
		.E_MemtoReg(E_MemtoReg),
		.E_RegWrite(E_RegWrite),

		.D_Tnew(D_Tnew),
		.E_Tnew(E_Tnew)
	);
	//**********  DE  **********//
	wire [31:0]E_FWD_rs_data,E_FWD_rt_data;

	//**********  Stage_E  **********//
	
	assign E_FWD_rs_data = (E_rs_addr == 0) ? 0 :
                           (E_rs_addr == M_RegWaddr && M_RegWrite && M_Tnew==0) ? M_GRFWD :
                           (E_rs_addr == W_RegWaddr && W_RegWrite) ? W_GRFWD :
                           E_rs_data;

    assign E_FWD_rt_data = (E_rt_addr == 0) ? 0 :
                           (E_rt_addr == M_RegWaddr && M_RegWrite && M_Tnew==0) ? M_GRFWD :
                           (E_rt_addr == W_RegWaddr && W_RegWrite ) ? W_GRFWD :
                           E_rt_data;

	assign E_GRFWD = (E_MemtoReg == 2) ? E_PC + 8 :
                     32'bz;
	ALU alu1(
	.ALUOp(E_ALUOp),
	.RD1(E_FWD_rs_data),
	.RD2((E_ALUSrc==0)?E_FWD_rt_data:E_Signimm),
	.ALUResult(E_ALUResult)
	//.if_beq(if_beq)
	);
	wire [31:0] E_MDU_HI, E_MDU_LO,E_MDUResult,M_MDUResult,W_MDUResult;

	MDU E_mdu(
        .clk(clk),
        .reset(reset),
        
        .MDUOp(E_MDUOp),
        .RD1(E_FWD_rs_data),
        .RD2(E_FWD_rt_data),
        .MDEN(E_MDEN),
        
        .Busy(E_MDU_Busy),
        .HI(E_MDU_HI),
        .LO(E_MDU_LO)
    );

	assign E_MDUResult = (E_MDUOp == `MDU_mfhi) ? E_MDU_HI :
                      (E_MDUOp == `MDU_mflo) ? E_MDU_LO :
                      32'bz;
wire en=1;
	//**********  EM  **********//
	E_M_reg EM_reg(
		.clk(clk),
		.reset(reset),
		.En(en),

		.E_PC(E_PC),
    	.E_Instr(E_Instr),
    	.E_rt_data(E_FWD_rt_data),
    	.E_Signimm(E_Signimm),
    	.E_ALUResult(E_ALUResult),
    	.E_RegWaddr(E_RegWaddr),
		.E_rt_addr(E_rt_addr),

		.M_RegWaddr(M_RegWaddr),
    	.M_PC(M_PC),
    	.M_Instr(M_Instr), 
    	.M_rt_data(M_rt_data),
    	.M_Signimm(M_Signimm),
    	.M_ALUResult(M_ALUResult),
		.M_rt_addr(M_rt_addr),

		.E_MemtoReg(E_MemtoReg),
		.E_MemWrite(E_MemWrite),
		.E_RegWrite(E_RegWrite),

    	.M_MemtoReg(M_MemtoReg),
		.M_MemWrite(M_MemWrite),
		.M_RegWrite(M_RegWrite),
		
		.E_Tnew(E_Tnew),
		.M_Tnew(M_Tnew),

		.E_MDUResult(E_MDUResult),
		.M_MDUResult(M_MDUResult),
		.E_DEOp(E_DEOp),
		.M_DEOp(M_DEOp),
		.E_BEOp(E_BEOp),
		.M_BEOp(M_BEOp)

	);
	//**********  EM  **********//
	wire [31:0]M_FWD_rt_data;
	
	//**********  Stage_M  **********//

	assign M_FWD_rt_data = (M_rt_addr == 0) ? 0 :
                           (M_rt_addr == W_RegWaddr && W_RegWrite) ? W_GRFWD :
                           M_rt_data;

	

	 M_BE _be(
        .BEOp(M_BEOp),
        .Addr(M_ALUResult),
        .rt_data(M_FWD_rt_data),
        .m_data_byteen(m_data_byteen),
        .m_data_wdata(m_data_wdata)
    );


    M_DE _de(
        .DEOp(M_DEOp),
        .wAddr(M_ALUResult),
        .m_data_rdata(m_data_rdata),
        .DMRD(M_DMRD)
    );

	assign M_GRFWD = (M_MemtoReg == 2) ? M_PC + 8 :
					 (M_MemtoReg == 3) ? M_MDUResult:
                     (M_MemtoReg == 0) ? M_ALUResult :
                     32'bz;

	//**********  MW  **********//


	M_W_reg MW_reg(
		.clk(clk),
		.reset(reset),
		.En(en),

		.M_PC(M_PC),
    	.M_Instr(M_Instr),
    	.M_ALUResult(M_ALUResult),
   	 	.M_DM_outdata(M_DMRD),
    	.M_RegWaddr(M_RegWaddr),
		.M_MDUResult(M_MDUResult),

		.W_MDUResult(W_MDUResult),
    	.W_RegWaddr(W_RegWaddr),
    	.W_PC(W_PC),
    	.W_Instr(W_Instr),
    	.W_ALUResult(W_ALUResult),
    	.W_DM_outdata(W_dm_outdata),

		.M_MemtoReg(M_MemtoReg),
		.M_RegWrite(M_RegWrite),

		.W_RegWrite(W_RegWrite),
    	.W_MemtoReg(W_MemtoReg)
	);

	assign W_GRFWD = (W_MemtoReg==0)?W_ALUResult:
					(W_MemtoReg==1)?W_dm_outdata:
					(W_MemtoReg==3)?W_MDUResult:
					W_PC+8;

	assign w_grf_addr = W_RegWaddr;
    assign w_grf_wdata = W_GRFWD;
    assign w_grf_we = W_RegWrite;
    assign w_inst_addr = W_PC;
	assign m_inst_addr = M_PC;
    assign m_data_addr = M_ALUResult;
endmodule
`default_nettype none
