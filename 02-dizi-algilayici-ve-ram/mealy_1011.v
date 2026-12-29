// 1011 dizi algilayici (Mealy, ortusmeli)
module mealy_1011 (
    input  clk,
    input  reset,
    input  bit_in,
    output found
);
    parameter S0 = 0, S1 = 1, S2 = 2, S3 = 3;
    reg [1:0] state;

    always @(posedge clk) begin
        if (reset)
            state <= S0;
        else begin
            case (state)
                S0: if (bit_in) state <= S1; else state <= S0;
                S1: if (bit_in) state <= S1; else state <= S2;
                S2: if (bit_in) state <= S3; else state <= S0;
                S3: if (bit_in) state <= S1; else state <= S2; // son 1 yeni dizinin ilk biti olabilir
            endcase
        end
    end

    assign found = (state == S3) & bit_in;
endmodule
