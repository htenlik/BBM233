`timescale 1 ns/10 ps
module and_module_tb;
localparam period = 20;
reg a,b;
reg[1:0] count = 2'b00;
wire f;
integer i;
and_module uut(.a(a), .b(b), .f(f));
initial begin
$dumpfile("result.vcd");
$dumpvars;
for (i = 0; i < 4; i++) begin
{a,b} = count;
count += 1;
#period;
end
$finish;
end
endmodule
