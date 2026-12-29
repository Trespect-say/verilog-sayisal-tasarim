`timescale 1ns/1ps
module tb_1011;

    reg clk, reset, bit_in;
    wire found_moore, found_mealy;
    wire [3:0] sayi;
    wire [2:0] moore_durum;
    reg mealy_once;

    moore_1011 m1 (.clk(clk), .reset(reset), .bit_in(bit_in), .found(found_moore));
    mealy_1011 m2 (.clk(clk), .reset(reset), .bit_in(bit_in), .found(found_mealy));
    eslesme_sayaci s1 (.clk(clk), .reset(reset), .found(found_mealy), .sayi(sayi));

    assign moore_durum = m1.state;

    initial clk = 0;
    always #5 clk = ~clk;

    // Girisler dusen kenarda degisir
    task ver(input b);
        begin
            @(negedge clk);
            reset  = 0;
            bit_in = b;
        end
    endtask

    task rst;
        begin
            @(negedge clk);
            reset  = 1;
            bit_in = 0;
        end
    endtask

    always @(posedge clk) begin
        mealy_once = found_mealy;
        #1 $display("reset=%b bit=%b | moore: S%0d found=%b | mealy found (kenardan once)=%b | sayac=%0d",
                    reset, bit_in, moore_durum, found_moore, mealy_once, sayi);
    end

    initial begin
        $dumpfile("tb_1011.vcd");
        $dumpvars(0, tb_1011);

        reset = 1; bit_in = 0;

        $display("--- Ortak test: 1011011 ---");
        ver(1); ver(0); ver(1); ver(1); ver(0); ver(1); ver(1);

        rst;
        $display("--- Kendi testim: 1011 00 1010 reset 1011 ---");
        ver(1); ver(0); ver(1); ver(1);
        ver(0); ver(0);
        ver(1); ver(0); ver(1); ver(0);
        rst;
        ver(1); ver(0); ver(1); ver(1);

        @(negedge clk);
        $finish;
    end

endmodule
