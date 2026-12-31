`timescale 1ns/1ps

module threeor(
    input a, b, c,
    output d, e
);
    assign d = a|b;
    assign e = d|c;
endmodule
