module jkff (
    input J,      // Data input
    input K,      // Data input
    input CLK,    // Clock input
    input RESET,  // Asynchronous reset, active high
    output reg Q  // Output
);

always @(posedge CLK or posedge RESET) begin
        if (RESET) begin
            Q <= 1'b0;  // Reset state
        end else begin
            case ({J, K})
                2'b00: Q <= Q;       // No change
                2'b01: Q <= 1'b0;    // Reset Q to 0
                2'b10: Q <= 1'b1;    // Set Q to 1
                2'b11: Q <= ~Q;      // Toggle Q
                default: Q <= Q;     // Safety fallback
            endcase
        end
    end
    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
endmodule