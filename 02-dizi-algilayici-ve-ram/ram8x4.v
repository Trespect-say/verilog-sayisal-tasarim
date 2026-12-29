// 8 x 4 RAM, senkron okuma ve yazma
module ram8x4 (
    input            clk,
    input            we,
    input            re,
    input      [2:0] waddr,
    input      [2:0] raddr,
    input      [3:0] din,
    output reg [3:0] dout
);
    reg [3:0] mem [0:7];

    always @(posedge clk) begin
        if (we) mem[waddr] <= din;
        if (re) dout <= mem[raddr];
    end
endmodule
