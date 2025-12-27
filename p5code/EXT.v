module EXT(
    input [15:0] imm16,
    input EXTOp,
    output [31:0] Signimm
    );

    assign Signimm = (ExtOp==0)? {{16{1'b0}},imm16[15:0]}:
						  {{16{imm16[15]}}, imm16[15:0]};
endmodule