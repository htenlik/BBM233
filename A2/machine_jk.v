module machine_jk(
    input wire x,
    input wire CLK,
    input wire RESET,
    output wire F,
    output wire [2:0] S
);
    wire [2:0] J, K;

    jkff state0 (.J(J[0]), .K(K[0]), .CLK(CLK), .RESET(RESET), .Q(S[0]));
    jkff state1 (.J(J[1]), .K(K[1]), .CLK(CLK), .RESET(RESET), .Q(S[1]));
    jkff state2 (.J(J[2]), .K(K[2]), .CLK(CLK), .RESET(RESET), .Q(S[2]));


    assign J[2] = S[1] | ~S[0] & x;
    assign K[2] = S[1]&~S[0]&x | S[1]&S[0]&~x;
    assign J[1] = S[2]^S[0] | S[0]&x;
    assign K[1] = ~S[2]&~x | S[0]&x ;
    assign J[0] = ~S[2]&~S[1] | ~x;
    assign K[0] = ~x | S[2]&~S[1];

    assign F = S[2] & S[1] & S[0];


    endmodule