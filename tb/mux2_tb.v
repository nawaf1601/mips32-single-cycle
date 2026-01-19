//Author Nawaf Gadban

//Creation Date  18/1/2026


`timescale 1ns/1ps

module mux2_tb;

    // Parameters
    parameter W = 32;

    // Testbench signals
    reg              sel;
    reg  [W-1:0]     data_0;
    reg  [W-1:0]     data_1;
    wire [W-1:0]     y;



    // Test sequence
    initial begin
        // Test 1: sel = 0 → y = data_0
        sel = 0;
        data_0  = 32'hAAAAAAAA;
        data_1  = 32'h55555555;
        #10;

        // Test 2: sel = 1 → y = data_1
        sel = 1;
        #100;

        // Test 3: change inputs, sel = 0
        sel = 0;
        data_0  = 32'h12345678;
        data_1  = 32'h87654321;
        #100;

        // Test 4: sel = 1 again
        sel = 1;
        #100;

        // Finish simulation
        $display("mux2 test completed");
    end
	 

    // DUT (Device Under Test)
    mux2 #(W) dut (
        .sel(sel),
        .data_0(data_0),
        .data_1(data_1),
        .y(y)
    );
endmodule
