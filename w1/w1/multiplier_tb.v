`timescale 1ns/10ps

module multiplier_tb;
    reg [2:0] A, B;
    wire [5:0] P;
    wire C1, C2, C3, C4, C5, C6, C7;

   and(P[0] , A[0] ,B[0]);

   half_adder ha1( (A[0]&B[1]), (A[1]&B[0]), P[1], C1);
   half_adder ha2( (A[1]&B[1]), (A[2]&B[0]), C2, C3);
   full_adder fa1((A[0]&B[2]), C2, C1, P[2], C4);
   full_adder fa2 ((A[1]&B[2]), (B[1]&A[2]), C3, C5, C6);
   half_adder ha3 (C5, C4, P[3], C7);
   full_adder fa3((B[2]&A[2]), C6, C7, P[4], P[5]);

    initial begin
        $dumpfile("multiplier_tb.vcd");
        $dumpvars(0, multiplier_tb);

        for(integer i = 0 ; i < 8 ; i = i + 1) begin
            for(integer j = 0 ; j < 8 ; j = j + 1) begin
                A = i;
                B = j;
                #10;
            end
        end

        $finish;
    end
endmodule
