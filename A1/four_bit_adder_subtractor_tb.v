`timescale 1ns/1ps
module four_bit_adder_subtractor_tb;

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!

    reg [3:0] A, B;
    reg subtract;
    wire [3:0] S;
    wire Cout;
    four_bit_adder_subtractor fb(A, B, subtract, S, Cout);
    integer i, j;
    initial begin
        for (i = 0; i < 16; i = i + 1)begin
            for (j = 0; j < 16; j = j + 1)begin
                A = i[3:0];
                B = j[3:0];
                subtract = 0;
                #10;
                end
            end

        for (i = 0; i < 16; i = i + 1)begin
            for (j = 0; j < 16; j = j + 1)begin
                A = i[3:0];
                B = j[3:0];
                subtract = 1;
                #10;
                end
            end


    end
endmodule
