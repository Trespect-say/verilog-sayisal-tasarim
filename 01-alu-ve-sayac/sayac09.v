// 0-9 sayac
module sayac09 (
    input clk,
    input reset,
    input enable,
    output reg [3:0] q
);
    always @(posedge clk) begin
        if (reset)
            q <= 0;
        else if (enable) begin
            if (q == 9)
                q <= 0;
            else
                q <= q + 1;
        end
    end
endmodule
