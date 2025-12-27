
`include "def.v"

/*
`define word                m_data_rdata[31:0]
`define half_word           m_data_rdata[(16*wAddr[1] + 15) -: 16]
`define byte                m_data_rdata[(8*wAddr[1:0] + 7) -: 8]
`define half_word_sign      m_data_rdata[16*wAddr[1] + 15]
`define byte_sign           m_data_rdata[8*wAddr[1:0] + 7]
*/

module M_DE(
    input [31:0] wAddr,
    input [2:0] DEOp,
    input [31:0] m_data_rdata,
    output reg [31:0] DMRD
    );

    always @(*) begin
        case(DEOp) 
            0: DMRD = m_data_rdata[31:0];
            2: DMRD = (wAddr[1]==0)?{{16{m_data_rdata[15]}},m_data_rdata[15:0]}:{{16{m_data_rdata[31]}},m_data_rdata[31:16]};
            //`DE_lhu: DMRD = {{16{1'b0}}, `half_word};
            1: DMRD =   (wAddr[1:0]==0)? {{24{m_data_rdata[7]}},m_data_rdata[7:0]}:
					    (wAddr[1:0]==1)? {{24{m_data_rdata[15]}},m_data_rdata[15:8]}:
					    (wAddr[1:0]==2)? {{24{m_data_rdata[23]}},m_data_rdata[23:16]}:
					                     {{24{m_data_rdata[31]}},m_data_rdata[31:24]};
            //`DE_lbu: DMRD = {{24{1'b0}}, `byte};
        endcase 
    end

endmodule
