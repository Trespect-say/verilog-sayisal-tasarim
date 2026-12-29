`timescale 1ns / 1ps

// 8 bit LFSR, geri besleme bitleri 7, 5, 4, 3
module lfsr8(
        input clk, reset, step,
        input [7:0] seed,
        output reg [7:0] q
    );

    always @(posedge clk)
    begin
            if (reset)
                    q <= seed;
            else if (step)
                    q <= {q[6:0], (q[7] ^ q[5] ^ q[4] ^ q[3])};
    end

endmodule
