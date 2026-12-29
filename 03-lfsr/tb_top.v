`timescale 1ns / 1ps

module tb_top;

    parameter N = 4;

    reg clk, reset, enable;
    reg [7:0] seed;
    wire [7:0] q, count;
    wire step;

    integer adim = 0;
    integer kenar = 0;
    integer periyot = 0;
    integer periyot_kenar = 0;
    reg [7:0] q_eski, count_eski;

    top #(N) uut (
            .clk(clk),
            .reset(reset),
            .enable(enable),
            .seed(seed),
            .q(q),
            .count(count),
            .step(step)
    );

    always #5 clk = ~clk;

    always @(posedge clk)
    begin
            if (!reset && enable)
                    kenar = kenar + 1;
            if (step)
                    adim = adim + 1;
    end

    // ilk 5 adimi yazdir, seed'e donunce periyodu kaydet
    always @(q)
    begin
            if (adim >= 1 && adim <= 5)
                    $display("adim %0d: q = %b = %0d", adim, q, q);
            if (adim > 0 && q == seed && periyot == 0) begin
                    periyot = adim;
                    periyot_kenar = kenar;
            end
    end

    // 300 adimda donmezse hata
    initial begin
            #(300*N*10);
            $display("HATA: 300 adimda seed'e donmedi");
            $finish;
    end

    initial begin
            $dumpfile("tb_top.vcd");
            $dumpvars(0, tb_top);

            clk = 0;
            seed = 8'd50;
            reset = 1;
            enable = 0;
            #20;
            reset = 0;
            enable = 1;
            $display("N = %0d, seed = %0d (%b)", N, seed, seed);

            // enable = 0 iken degerler korunmali
            wait (adim == 100);
            @(negedge clk);
            enable = 0;
            q_eski = q;
            count_eski = count;
            repeat (20) @(negedge clk);
            $display("durdur: q %0d -> %0d, count %0d -> %0d", q_eski, q, count_eski, count);
            enable = 1;

            wait (periyot > 0);
            $display("periyot = %0d adim, %0d clock kenari (1 adim = %0d kenar)", periyot, periyot_kenar, periyot_kenar/periyot);

            // reset enable'dan bagimsiz olmali
            repeat (10*N+2) @(negedge clk);
            enable = 0;
            $display("reset oncesi: q = %0d, count = %0d", q, count);
            reset = 1;
            @(negedge clk);
            reset = 0;
            $display("reset sonrasi: q = %0d, count = %0d", q, count);

            $finish;
    end

endmodule
