`timescale 1ns / 1ps

module machine_d_tb;

    reg x;
    reg CLK;
    reg RESET;
    wire F;
    wire [2:0] S;

    machine_d uut (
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

        #10 x = 1;
        #20 x = 0;
        #30 x = 1;
        #40 x = 0;

        #50 $stop;
    end
endmodule