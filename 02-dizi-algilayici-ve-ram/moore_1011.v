// 1011 dizi algilayici (Moore, ortusmeli)
module moore_1011 (
    input  clk,
    input  reset,
    input  bit_in,
    output found
);
    parameter S0 = 0, S1 = 1, S2 = 2, S3 = 3, S4 = 4;

    reg [2:0] state;
    always @(posedge clk) begin
        if (reset)
            state <= S0;
        else begin
            case (state)
                S0: if (bit_in) state <= S1; else state <= S0;
                S1: if (bit_in) state <= S1; else state <= S2;
                S2: if (bit_in) state <= S3; else state <= S0;
                S3: if (bit_in) state <= S4; else state <= S2;
                S4: if (bit_in) state <= S1; else state <= S2;
                default: state <= S0; // kullanilmayan durumlar
            endcase
        end
    end
    assign found = (state == S4);
endmodule
