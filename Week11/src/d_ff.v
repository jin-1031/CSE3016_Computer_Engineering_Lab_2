`timescale 1ns/1ps

module d_ff(
    input clk, d, CLR,
    output reg q,
    output qn
);
    assign qn = ~q;
    always @(negedge clk) begin
        q <= CLR ? 1'b0 : d;
    end
endmodule
