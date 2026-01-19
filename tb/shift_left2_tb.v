`timescale 1ns/1ps

module shift_left2_tb;

    reg  [31:0] in;
    wire [31:0] out;

    shift_left2 dut (
        .in(in),
        .out(out)
    );

    initial begin
        // Test 1: 0
        in = 32'h00000000; #10;

        // Test 2: 1 -> 4
        in = 32'h00000001; #10;

        // Test 3: 0x00000003 -> 0x0000000C
        in = 32'h00000003; #10;

        // Test 4: sign-extended -1 (0xFFFFFFFF) -> 0xFFFFFFFC
        in = 32'hFFFFFFFF; #10;

        // Test 5: 0x40000000 -> 0x00000000 (overflow wraps)
        in = 32'h40000000; #10;

        $display("shift_left2 test completed");
        $stop;
    end

endmodule
