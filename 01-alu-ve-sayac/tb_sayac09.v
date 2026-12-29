`timescale 1ns/1ps
module tb_sayac09;

    reg clk, reset, enable;
    wire [3:0] q;

    sayac09 uut (.clk(clk), .reset(reset), .enable(enable), .q(q));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("sayac09.vcd");
        $dumpvars(0, tb_sayac09);

        reset = 1; enable = 1;
        #20 reset = 0;
        #130 enable = 0;
        #40 enable = 1;
        #30 reset = 1;
        #10 reset = 0;
        #30 $finish;
    end

    always @(posedge clk)
        #1 $display("reset=%b enable=%b q=%0d", reset, enable, q);

endmodule
