// Kapi seviyesinde tam toplayici
module full_adder (
    input  a,
    input  b,
    input  cin,
    output sum,
    output cout
);
    wire p, g, t;

    xor x1 (p, a, b);
    xor x2 (sum, p, cin);
    and a1 (g, a, b);
    and a2 (t, p, cin);
    or  o1 (cout, g, t);
endmodule
