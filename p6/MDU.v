`timescale 1ns / 1ps
`include "def.v"

module MDU(
    input clk,
    input reset,

    input [3:0] MDUOp,
    input [31:0] RD1,
    input [31:0] RD2,
    input MDEN,

    output reg Busy,
    output reg [31:0] HI,
    output reg [31:0] LO
    );

    reg [31:0] clk_n, temp_HI, temp_LO;

    initial begin
        HI = 0;
        LO = 0;
        temp_HI = 0;
        temp_LO = 0;
        clk_n = 0;
    end

    always @(posedge clk) 
    begin
        if(MDUOp == `MDU_mthi) HI <= RD1;
        else if(MDUOp == `MDU_mtlo) LO <= RD1; 
        if(reset) begin
            clk_n <= 0;
            Busy <= 1'b0;
            HI <= 32'd0;
            LO <= 32'd0;
        end else begin
            if(clk_n == 0) 
            begin
                if(MDEN) 
                begin
                    if(MDUOp == `MDU_multu) 
                    begin
                    {temp_HI, temp_LO} <= RD1 * RD2;
                    clk_n <= 5;
                    end

                    else if(MDUOp == `MDU_mult) 
                    begin
                    {temp_HI, temp_LO} <= $signed(RD1) * $signed(RD2);
                    clk_n <= 5;
                    end

                    else if(MDUOp == `MDU_div) 
                    begin
                        temp_LO <= $signed(RD1) / $signed(RD2);
                        temp_HI <= $signed(RD1) % $signed(RD2);
                        clk_n <= 10;
                    end 

                    else if(MDUOp == `MDU_divu) 
                    begin
                        temp_LO <= RD1 / RD2;
                        temp_HI <= RD1 % RD2;  
                        clk_n <= 10;            
                    end    
                    Busy <= 1;
                end 
                else 
                begin
                    clk_n <= 0;
                end
            end 
            else if(clk_n == 1) 
            begin
                LO <= temp_LO;
                HI <= temp_HI;
                Busy <= 1'b0;
                clk_n <= 0;
            end 
            else
            clk_n <= clk_n - 1;
        end
    end


endmodule

