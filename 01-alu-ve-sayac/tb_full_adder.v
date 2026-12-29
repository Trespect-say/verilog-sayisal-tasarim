`timescale 1ns/1ps
module tb_full_adder;

    reg  a, b, cin;
    wire sum, cout;

    full_adder uut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    integer i;
    integer hata;
    reg [1:0] beklenen;

    initial begin
        hata = 0;
        for (i = 0; i < 8; i = i + 1) begin
            {a, b, cin} = i;
            #10;
            beklenen = a + b + cin;
            if ({cout, sum} !== beklenen) begin
                hata = hata + 1;
                $display("HATA: a=%b b=%b cin=%b", a, b, cin);
            end
        end
        $display("Toplam hata: %0d", hata);
        $finish;
    end

endmodule
