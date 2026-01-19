
//Author Nawaf Gadban

//Creation Date  18/1/2026

/*
	Sign extension: 16-bit immediate to 32-bit
*/

module sign_extend (
    input  [15:0] imm16,
    output [31:0] imm32
);

    assign imm32 = {{16{imm16[15]}}, imm16};

endmodule
