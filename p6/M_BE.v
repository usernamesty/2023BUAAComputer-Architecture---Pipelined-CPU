`timescale 1ns / 1ps
`include "def.v"

module M_BE(
    input [2:0] BEOp,
    input [31:0] Addr,
    input [31:0] rt_data,
    output reg [3:0] m_data_byteen,
    output reg [31:0] m_data_wdata
    );

    always @(*) begin
        if(BEOp==0) m_data_wdata = rt_data[31:0];
        else if(BEOp==2) 
            begin
                if(Addr[1] == 1'b0) m_data_wdata = {16'b0, rt_data[15:0]};
                else m_data_wdata = {rt_data[15:0], 16'b0};
            end
        else if(BEOp==1)
            begin
                if(Addr[1:0] == 2'b00) m_data_wdata = {24'b0, rt_data[7:0]};
                else if(Addr[1:0] == 2'b01) m_data_wdata = {16'b0, rt_data[7:0], 8'b0};
                else if(Addr[1:0] == 2'b10) m_data_wdata = {8'b0, rt_data[7:0], 16'b0};
                else if(Addr[1:0] == 2'b11) m_data_wdata = {rt_data[7:0], 24'b0};
           end
           else m_data_wdata = 32'd0;

        if(BEOp==0)
            m_data_byteen = 4'b1111;
				else if(BEOp==2)  
            begin
                if(Addr[1] == 1'b0) m_data_byteen = 4'b0011;
                else m_data_byteen = 4'b1100;
            end
				else if(BEOp==1)
            begin
                if(Addr[1:0] == 2'b00) m_data_byteen = 4'b0001;
                else if(Addr[1:0] == 2'b01) m_data_byteen = 4'b0010;
                else if(Addr[1:0] == 2'b10) m_data_byteen = 4'b0100;
                else if(Addr[1:0] == 2'b11) m_data_byteen = 4'b1000;
            end
           else m_data_byteen = 4'b0000;
      
    end


endmodule

