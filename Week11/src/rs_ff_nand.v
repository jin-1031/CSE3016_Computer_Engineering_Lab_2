`timescale 1ns/1ps

module rs_ff_nand(
    input clk, r, s,
    output q, qn
);
    assign q = ~((~(s&clk)) & qn);
    assign qn = ~((~(r&clk))&q);
endmodule
