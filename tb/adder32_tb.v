//Author Nawaf Gadban

//Creation Date  18/1/2026


`timescale 1ns/1ps

module adder32_tb;

    reg  [31:0] a;
    reg  [31:0] b;
    wire [31:0] y;



    initial begin
        // Test 1
        a = 32'd0;
        b = 32'd0;
        #10;

        // Test 2
        a = 32'd1;
        b = 32'd1;
        #10;

        // Test 3
        a = 32'hFFFFFFFF;
        b = 32'd1;
        #10;

        // Test 4
        a = 32'd12345678;
        b = 32'd11111111;
        #10;

        $display("adder32 test completed");
        $stop;
    end
	 
    // DUT
    adder32 dut (
        .a(a),
        .b(b),
        .y(y)
    );
	 
endmodule
