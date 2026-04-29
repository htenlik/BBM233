`timescale 1 ns/10 ps
module four_bit_rca_tb;

  // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] S;
    wire Cout;
    four_bit_rca UUT(.A(A), .B(B), .Cin(Cin), .S(S), .Cout(Cout));
    integer i, j;
    initial begin
        $dumpfile("four_bit_rca_tb.vcd");
        $dumpvars;
        for (i = 0; i < 16; i = i + 1)begin
            for (j = 0; j < 16; j = j + 1)begin
               A = i[3:0];
               B = j[3:0];
               Cin = 0;
               #10;
           end
       end

        for (i = 0; i < 16; i = i + 1)begin
            for (j = 0; j < 16; j = j + 1)begin
                A = i[3:0];
                B = j[3:0];
                Cin = 1;
                #10;
            end
        end

        end
endmodule