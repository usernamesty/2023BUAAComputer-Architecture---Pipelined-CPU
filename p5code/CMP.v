`include "def.v"
module CMP(
    input [2:0] CMPOp,
    input [31:0] rsData,
    input [31:0] rtData,
    output jump
);

assign jump=(CMPOp == `CMP_beq && rsData==rtData) ? 1 : 0 ; 

endmodule