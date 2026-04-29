module machine_d(
    input wire x,
    input wire CLK,
    input wire RESET,
    output wire F,
    output wire [2:0] S
);

    wire [2:0] next_state;

    dff state0 (.D(next_state[0]), .CLK(CLK), .RESET(RESET), .Q(S[0]));
    dff state1 (.D(next_state[1]), .CLK(CLK), .RESET(RESET), .Q(S[1]));
    dff state2 (.D(next_state[2]), .CLK(CLK), .RESET(RESET), .Q(S[2]));

    assign next_state[2] = S[2]^S[1] | ~S[2]&~S[0]&x | S[1]&~S[0]&~x | S[1]&S[0]&x;
    assign next_state[1] = ~S[2]&~S[1]&S[0] | S[1]&~S[0]&~x | S[2]&~S[0] | S[2]&x ;
    assign next_state[0] = ~S[0]&~x | S[1]&S[0]&x | ~S[2]&~S[1]&x;

    assign F = S[0] & S[1] & S[2];

endmodule