module counter_jk(input reset, input clk, input mode, output [2:0] count);

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
 wire Q0, Q1, Q2;       // Outputs of the flip-flops
    wire J0, K0, J1, K1, J2, K2;  // JK inputs for the flip-flops
    wire [2:0] binary_next, gray_next;

    // Binary and Gray next state logic
    assign binary_next = {count[2], count[1], count[0]} + 1;
    assign gray_next = {binary_next[2], binary_next[2] ^ binary_next[1], binary_next[1] ^ binary_next[0]};

    // Generate next state based on mode
    assign {J0, K0} = mode ? {gray_next[0], ~gray_next[0]} : {binary_next[0], ~binary_next[0]};
    assign {J1, K1} = mode ? {gray_next[1], ~gray_next[1]} : {binary_next[1], ~binary_next[1]};
    assign {J2, K2} = mode ? {gray_next[2], ~gray_next[2]} : {binary_next[2], ~binary_next[2]};

    // Instantiate JK flip-flops
    jk_sync_res jk0(.J(J0), .K(K0), .clk(clk), .sync_reset(reset), .Q(Q0));
    jk_sync_res jk1(.J(J1), .K(K1), .clk(clk), .sync_reset(reset), .Q(Q1));
    jk_sync_res jk2(.J(J2), .K(K2), .clk(clk), .sync_reset(reset), .Q(Q2));

    // Assign the current state to output
    assign count = {Q2, Q1, Q0};
endmodule