`timescale 1ns/1ps

module mux(
    input a, b, c, d, s0, s1,
    output m
);
    assign m = a&(~s1)&(~s0) | b&(~s1)&s0 | c&s1&(~s0) | d&s1&s0;
endmodule
