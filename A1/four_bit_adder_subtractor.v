module four_bit_adder_subtractor(A, B, subtract, Result, Cout);
    input [3:0] A;
    input [3:0] B;
    input subtract;
    output [3:0] Result;
    output Cout;

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    wire [3:0] B_neg;
    wire [3:0] B_mux;

    two_s_complement Bnot(.In(B), .Out(B_neg));
    four_bit_2x1_mux Mux(.In_1(B_neg), .In_0(B), .Select(subtract), .Out(B_mux));
    four_bit_rca Adder(.A(A), .B(B_mux), .Cin(0), .S(Result), .Cout(Cout));


endmodule
