`timescale 1ns / 1ps

// 0 ile N-1 arasinda sayan sayac
module counterN #(parameter N = 4)
    (
        input clk, reset, enable,
        output reg [7:0] count
    );

    always @(posedge clk)
    begin
            if (reset)
                    count <= 0;
            else if (enable) begin
                    if (count == N-1)
                            count <= 0;
                    else
                            count <= count + 1;
            end
    end

endmodule
