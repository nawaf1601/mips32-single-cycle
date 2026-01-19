//Author Nawaf Gadban

//Creation Date  18/1/2026


`timescale 1ns/1ps

module sign_extend_tb;

    reg  [15:0] imm16;
    wire [31:0] imm32;



    initial begin
        // Test 1: 0
        imm16 = 16'h0000; #10;

        // Test 2: +1
        imm16 = 16'h0001; #10;

        // Test 3: max positive (0x7FFF)
        imm16 = 16'h7FFF; #10;

        // Test 4: -1 (0xFFFF) should become 0xFFFFFFFF
        imm16 = 16'hFFFF; #10;

        // Test 5: most negative (0x8000) should become 0xFFFF8000
        imm16 = 16'h8000; #10;

        $display("sign_extend test completed");
        $stop;
    end
	 
    sign_extend dut (
        .imm16(imm16),
        .imm32(imm32)
    );
	 
endmodule
