// Bulunan eslesmeleri sayar
module eslesme_sayaci (
    input  clk,
    input  reset,
    input  found,
    output reg [3:0] sayi
);
    always @(posedge clk) begin
        if (reset)
            sayi <= 0;
        else if (found)
            sayi <= sayi + 1;
    end
endmodule
