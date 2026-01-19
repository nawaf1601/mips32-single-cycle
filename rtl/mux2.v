
//Author Nawaf Gadban

//Creation Date  18/1/2026

/*
	2 inputs mux 
*/


module mux2 #(parameter W = 32) (
    input              	sel,
    input  [W-1:0]      data_0,
    input  [W-1:0]      data_1,
    output [W-1:0]      y
);

    assign y = sel ? data_1 : data_0;

endmodule
