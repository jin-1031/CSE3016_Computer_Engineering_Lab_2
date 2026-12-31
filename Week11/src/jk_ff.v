`timescale 1ns/1ps

module jk_ff(
    input clk, j, k, CLR,
    output reg q,
    output qn
);
    assign qn = ~q;
    always @(negedge clk) begin
        if (CLR) q <= 1'b0;
        else q <= (j & ~q) | (~k & q);
    end
endmodule
