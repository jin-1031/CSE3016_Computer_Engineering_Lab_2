`timescale 1ns/1ps

module encoder(
    input a, b, c, d,
    output e0, e1
);
    assign e0 = c | d;
    assign e1 = b | d;
endmodule
