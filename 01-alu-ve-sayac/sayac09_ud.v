// Yukari/asagi sayan, yuklenebilen 0-9 sayac
module sayac09_ud (
    input clk,
    input reset,
    input enable,
    input up,          // 1 yukari, 0 asagi
    input load,        // d degerini yukle
    input [3:0] d,
    output reg [3:0] q
);
    always @(posedge clk) begin
        if (reset)
            q <= 0;
        else if (load)
            q <= d;
        else if (enable) begin
            if (up == 1) begin
                if (q == 9) q <= 0;
                else        q <= q + 1;
            end
            else begin
                if (q == 0) q <= 9;
                else        q <= q - 1;
            end
        end
    end
endmodule
