`timescale 1ns/1ps
module tb_sayac09_ud;

    reg clk, reset, enable, up, load;
    reg [3:0] d;
    wire [3:0] q;

    sayac09_ud uut (.clk(clk), .reset(reset), .enable(enable), .up(up),
                    .load(load), .d(d), .q(q));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("sayac09_ud.vcd");
        $dumpvars(0, tb_sayac09_ud);

        reset = 1; enable = 1; up = 1; load = 0; d = 0;
        #20 reset = 0;                 // yukari
        #120 up = 0;                   // 0'dan sonra 9'a donmeli
        #50 load = 1; d = 7;
        #10 load = 0;                  // asagi
        #30 enable = 0; up = 1;
        #20 enable = 1; load = 1; d = 8;
        #10 load = 0;                  // 9'dan sonra 0'a donmeli
        #30 $finish;
    end

    always @(posedge clk)
        #1 $display("reset=%b load=%b d=%0d enable=%b up=%b q=%0d", reset, load, d, enable, up, q);

endmodule
