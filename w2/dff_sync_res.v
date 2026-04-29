module dff_sync_res(D, clk, sync_reset, Q);
    input D;
    input clk;
    input sync_reset;
    output reg Q;


always @(posedge clk) begin
        if (sync_reset)
            Q <= 0;
        else
            Q <= D;
    end


endmodule 