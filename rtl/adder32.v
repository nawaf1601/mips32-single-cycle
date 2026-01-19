//Author Nawaf Gadban

//Creation Date  18/1/2026

/*
	this module adds 2 inputs (32bits each)
*/

module adder32 (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] y
);

    assign y = a + b;

endmodule
