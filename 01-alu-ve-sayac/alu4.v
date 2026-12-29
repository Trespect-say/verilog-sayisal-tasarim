// 4 bit ALU. Toplama ve cikarma ayni toplayici zincirini kullanir.
module alu4 (
    input  [3:0] a,
    input  [3:0] b,
    input  [1:0] op,      // 00 topla, 01 cikar, 10 AND, 11 OR
    output reg [3:0] y,
    output c,
    output v,
    output z
);
    wire sub;
    wire [3:0] bx, s;
    wire c1, c2, c3, c4;

    assign sub = ~op[1] & op[0];

    assign bx[0] = b[0] ^ sub;
    assign bx[1] = b[1] ^ sub;
    assign bx[2] = b[2] ^ sub;
    assign bx[3] = b[3] ^ sub;

    full_adder fa0 (a[0], bx[0], sub, s[0], c1);
    full_adder fa1 (a[1], bx[1], c1,  s[1], c2);
    full_adder fa2 (a[2], bx[2], c2,  s[2], c3);
    full_adder fa3 (a[3], bx[3], c3,  s[3], c4);

    always @(*) begin
        case (op)
            2'b00: y = s;
            2'b01: y = s;
            2'b10: y = a & b;
            2'b11: y = a | b;
        endcase
    end

    assign c = c4 & ~op[1];
    assign v = (c3 ^ c4) & ~op[1];
    assign z = ~(y[3] | y[2] | y[1] | y[0]);
endmodule
