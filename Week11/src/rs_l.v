`timescale 1ns/1ps

module rs_l(
    input r, s,
    output q, qn
);
    assign q = ~(r | qn);
    assign qn = ~(s | q);
endmodule
