
//------------- Definition of NPC -------------//
`define NPC_pc4     3'b000
`define NPC_jal     3'b010
`define NPC_jr      3'b011
`define NPC_beq     3'b001
`define NPC_bne     3'b100
//------------- Definition of CMP -------------//
`define CMP_beq     3'b001
`define CMP_bne     3'b010

//------------- Definition of ALU -------------//
`define ALU_add    3'b000
`define ALU_sub    3'b001
`define ALU_or     3'b010
`define ALU_lui    3'b011
`define ALU_slt    3'b100
`define ALU_sltu    3'b101
`define ALU_and   3'b110
//------------- Definition of MDU -------------//
`define MDU_mult    4'b0000
`define MDU_multu   4'b0001
`define MDU_div     4'b0010
`define MDU_divu    4'b0011
`define MDU_mfhi    4'b0100
`define MDU_mflo    4'b0101
`define MDU_mthi    4'b0110
`define MDU_mtlo    4'b0111


