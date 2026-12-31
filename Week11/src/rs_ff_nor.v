`timescale 1ns/1ps

module rs_ff_nor(
    input clk, r, s,
    output q, qn
);
    assign q = ~((r&clk)|qn);
    assign qn = ~((s&clk)|q);
endmodule
