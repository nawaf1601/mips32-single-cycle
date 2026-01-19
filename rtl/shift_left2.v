// Shift left by 2 (used for branch offset << 2)

module shift_left2 (
    input  [31:0] in,
    output [31:0] out
);
    assign out = in << 2;
endmodule
