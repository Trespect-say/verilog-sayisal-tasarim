`timescale 1ns/1ps
module tb_ram8x4;

    reg clk, we, re;
    reg [2:0] waddr, raddr;
    reg [3:0] din;
    wire [3:0] dout;

    ram8x4 uut (.clk(clk), .we(we), .re(re), .waddr(waddr), .raddr(raddr), .din(din), .dout(dout));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("tb_ram8x4.vcd");
        $dumpvars(0, tb_ram8x4);

        we = 0; re = 0; waddr = 0; raddr = 0; din = 0;

        @(negedge clk); we = 1; waddr = 0; din = 8;
        @(negedge clk);         waddr = 1; din = 9;
        @(negedge clk);         waddr = 2; din = 5;
        @(negedge clk);         waddr = 3; din = 0;

        // geri oku
        @(negedge clk); we = 0; re = 1; raddr = 0;
        @(negedge clk); $display("adres 0: yazilan 8, okunan %0d, ayni mi: %s", dout, (dout == 8) ? "evet" : "hayir"); raddr = 1;
        @(negedge clk); $display("adres 1: yazilan 9, okunan %0d, ayni mi: %s", dout, (dout == 9) ? "evet" : "hayir"); raddr = 2;
        @(negedge clk); $display("adres 2: yazilan 5, okunan %0d, ayni mi: %s", dout, (dout == 5) ? "evet" : "hayir"); raddr = 3;
        @(negedge clk); $display("adres 3: yazilan 0, okunan %0d, ayni mi: %s", dout, (dout == 0) ? "evet" : "hayir");

        $finish;
    end

endmodule
