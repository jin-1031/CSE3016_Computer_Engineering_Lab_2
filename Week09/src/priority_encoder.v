`timescale 1ns/1ps

module priority_encoder(
    input a, b, c, d,
    output e0, e1, na
);
    assign e0 = a | b;
    assign e1 = a | (~b)&c;
    assign na = (~a) & (~b) & (~c) & (~d);
endmodule
