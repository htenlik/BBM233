`timescale 1ns/1ps

module counter_tb;
    reg reset, clk, mode; 
    wire [2:0] count;
    integer i;
	
	//Comment the next line out when testing your JK flip flop implementation.
    counter_d uut(reset, clk, mode, count);
    // Uncomment the next line to test your JK flip flop implementation.
    // counter_jk c1(reset, clk, mode, count);

    initial begin
        // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
        // Make sure to use $finish statement to avoid infinite loops.
         // Initialize inputs
                clk = 0;
                reset = 0;
                mode = 0;

                // Test reset functionality
                #5 reset = 1;
                #10 reset = 0;

                // Test Binary mode (mode = 0)
                mode = 0;
                for (i = 0; i < 10; i = i + 1) begin
                    #10 clk = ~clk;  // Toggle clock
                end

                // Test Gray mode (mode = 1)
                mode = 1;
                for (i = 0; i < 10; i = i + 1) begin
                    #10 clk = ~clk;  // Toggle clock
                end

                $finish;  // End simulation
    end


        // Generate clock
        always #5 clk = ~clk;  // 10ns clock period
        // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!


endmodule