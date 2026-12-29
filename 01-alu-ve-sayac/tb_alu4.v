`timescale 1ns/1ps
module tb_alu4;

    reg  [3:0] a, b;
    reg  [1:0] op;
    wire [3:0] y;
    wire c, v, z;

    alu4 uut (.a(a), .b(b), .op(op), .y(y), .c(c), .v(v), .z(z));

    integer i, j, k;
    integer hata;

    reg [4:0] toplam;
    reg [3:0] y_dogru;
    reg c_dogru, v_dogru, z_dogru;

    initial begin
        hata = 0;

        for (i = 0; i < 4; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                for (k = 0; k < 16; k = k + 1) begin
                    op = i;
                    a  = j;
                    b  = k;
                    #10;

                    if (op == 0) begin
                        toplam  = {1'b0, a} + {1'b0, b};
                        y_dogru = toplam[3:0];
                        c_dogru = toplam[4];
                        v_dogru = (a[3] == b[3]) && (y_dogru[3] != a[3]);
                    end
                    else if (op == 1) begin
                        toplam  = {1'b0, a} + {1'b0, ~b} + 1;
                        y_dogru = toplam[3:0];
                        c_dogru = toplam[4];
                        v_dogru = (a[3] != b[3]) && (y_dogru[3] != a[3]);
                    end
                    else if (op == 2) begin
                        y_dogru = a & b;
                        c_dogru = 0;
                        v_dogru = 0;
                    end
                    else begin
                        y_dogru = a | b;
                        c_dogru = 0;
                        v_dogru = 0;
                    end
                    z_dogru = (y_dogru == 0);

                    if (y !== y_dogru || c !== c_dogru || v !== v_dogru || z !== z_dogru) begin
                        hata = hata + 1;
                        if (hata <= 5)
                            $display("HATA: op=%b a=%b b=%b  ALU: y=%b c=%b v=%b z=%b  dogrusu: y=%b c=%b v=%b z=%b",
                                     op, a, b, y, c, v, z, y_dogru, c_dogru, v_dogru, z_dogru);
                    end
                end
            end
        end
        $display("Toplam hata: %0d", hata);

        $display("");
        $display("Ornek islemler:");
        op=0; a=4'b0111; b=4'b0001; #10 $display("7+1   y=%b c=%b v=%b z=%b  (beklenen: 1000 0 1 0)", y, c, v, z);
        op=0; a=4'b1111; b=4'b0001; #10 $display("15+1  y=%b c=%b v=%b z=%b  (beklenen: 0000 1 0 1)", y, c, v, z);
        op=1; a=4'b0101; b=4'b0011; #10 $display("5-3   y=%b c=%b v=%b z=%b  (beklenen: 0010 1 0 0)", y, c, v, z);
        op=1; a=4'b0011; b=4'b0101; #10 $display("3-5   y=%b c=%b v=%b z=%b  (beklenen: 1110 0 0 0)", y, c, v, z);
        op=1; a=4'b0110; b=4'b0110; #10 $display("6-6   y=%b c=%b v=%b z=%b  (beklenen: 0000 1 0 1)", y, c, v, z);
        op=2; a=4'b1100; b=4'b1010; #10 $display("AND   y=%b c=%b v=%b z=%b  (beklenen: 1000 0 0 0)", y, c, v, z);
        op=3; a=4'b1100; b=4'b0011; #10 $display("OR    y=%b c=%b v=%b z=%b  (beklenen: 1111 0 0 0)", y, c, v, z);
        op=0; a=4'b1000; b=4'b1001; #10 $display("8+9   y=%b c=%b v=%b z=%b  (beklenen: 0001 1 1 0)", y, c, v, z);
        op=1; a=4'b0101; b=4'b0000; #10 $display("5-0   y=%b c=%b v=%b z=%b  (beklenen: 0101 1 0 0)", y, c, v, z);

        $finish;
    end

endmodule
