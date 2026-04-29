module machine_d(
    input wire x,
    input wire CLK,
    input wire RESET,
    output wire F,
    output wire [2:0] S
);
    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    wire Da, Db, Dc;
    wire [0:2] Q;
    dff dff0 (.D(Da), .CLK(CLK), .RESET(RESET), .Q(Q[0]));
    dff dff1 (.D(Db), .CLK(CLK), .RESET(RESET), .Q(Q[1]));
    dff dff2 (.D(Dc), .CLK(CLK), .RESET(RESET), .Q(Q[2]));
    assign Da = (~Q[0] & Q[1]) | (Q[0] & ~Q[1]) | (~Q[0] & ~Q[2] & x) | (Q[1] & ~Q[2] & ~x) | (Q[1] & Q[2] & x);
    assign Db =  (Q[1] & ~Q[2]) | (Q[1] & ~Q[2] & ~x) | (Q[0] & x) | (~Q[0] & ~Q[1] & Q[2]);
    assign Dc =  (~Q[0] & ~Q[1] & x) | (Q[1] & Q[2] & x) | (~Q[2] & ~x);
    assign F = (Q == 3'b111);
    assign S = Q;

endmodule