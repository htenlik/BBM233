`timescale 1ns / 1ps

module machine_jk_tb;
    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
reg x;
    reg CLK;
    reg RESET;

    wire F;
    wire [2:0] S;

    machine_jk uut (
        .x(x),
        .CLK(CLK),
        .RESET(RESET),
        .F(F),
        .S(S)
    );

    always #5 CLK = ~CLK;

    initial begin
        CLK = 0;
        RESET = 1;
        x = 0;

        #10 RESET = 0;

        #10 x = 0;

        #10 x = 1;

        #10 RESET = 1;
        #10 RESET = 0;

        #10 x = 0;
        #10 x = 1;
        #10 x = 0;
        #10 x = 1;

        #50 $finish;
    end


endmodule