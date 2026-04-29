`timescale 1ns/10ps
module four_bit_2x1_mux_tb;
	
	// Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
	reg [3:0] In_1;
    reg [3:0] In_0;
    reg Select;
    wire [3:0] Out;

	four_bit_2x1_mux four_bit_2x1_mux_0 (
        .In_1(4'b0001),
        .In_0(4'b0010),
        .Select(1'b1),
        .Out()
    );
    integer i, j;


    initial
        begin
        $dumpfile("four_bit_2x1_mux_tb.vcd");
        $dumpvars(0, four_bit_2x1_mux_tb);


        for (i = 0; i < 16; i = i + 1)
            begin
                for (j = 0; j < 16; j = j + 1)
                    begin
                        In_1 = i[3:0];
                        In_0 = j[3:0];

                        Select = 0;
                        #10;
                    end
            end

        for (i = 0; i < 16; i = i + 1)
            begin
                for (j = 0; j < 16; j = j + 1)
                    begin
                        In_1 = i[3:0];
                        In_0 = j[3:0];

                        Select = 1;
                        #10;
                    end
            end


        end
endmodule
