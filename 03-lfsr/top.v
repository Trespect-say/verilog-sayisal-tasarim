`timescale 1ns / 1ps

// LFSR her N clock'ta bir adim ilerler
module top #(parameter N = 4)
    (
        input clk, reset, enable,
        input [7:0] seed,
        output [7:0] q,
        output [7:0] count,
        output step
    );

    assign step = enable & (count == N-1);

    counterN #(N) sayac (
            .clk(clk),
            .reset(reset),
            .enable(enable),
            .count(count)
    );

    lfsr8 lfsr (
            .clk(clk),
            .reset(reset),
            .step(step),
            .seed(seed),
            .q(q)
    );

endmodule
