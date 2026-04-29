module counter_d(input reset, input clk, input mode, output [2:0] count);
    wire Q0, Q1, Q2;

        // Wires for next state logic
        wire D0, D1, D2;

        // Binary next state logic
        assign D0 = mode ? (Q2 ~^ Q1) : (~Q0);                        // Gray: XOR for bit 0
        assign D1 = mode ? (Q2 ~^ Q1) : (Q0 ^ Q1);                    // Gray: XOR for bit 1
        assign D2 = mode ? Q2 : (Q1 ^ Q2);                           // Binary/Gray transition logic

        // Instantiate D flip-flops
        dff_sync_res dff0(.D(D0), .clk(clk), .sync_reset(reset), .Q(Q0));
        dff_sync_res dff1(.D(D1), .clk(clk), .sync_reset(reset), .Q(Q1));
        dff_sync_res dff2(.D(D2), .clk(clk), .sync_reset(reset), .Q(Q2));

        // Assign the current state to output
        assign count = {Q2, Q1, Q0};
endmodule
