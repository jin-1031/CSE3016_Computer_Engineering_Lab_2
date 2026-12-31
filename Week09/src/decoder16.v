`timescale 1ns/1ps

module decoder16(
    input s0, s1, s2, s3,
    output a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p
);
    assign a = (~s0) & (~s1) & (~s2) & (~s3);
    assign b = (~s0) & (~s1) & (~s2) & s3;
    assign c = (~s0) & (~s1) & s2 & (~s3);
    assign d = (~s0) & (~s1) & s2 & s3;
    assign e = (~s0) & s1 & (~s2) & (~s3);
    assign f = (~s0) & s1 & (~s2) & s3;
    assign g = (~s0) & s1 & s2 & (~s3);
    assign h = (~s0) & s1 & s2 & s3;
    assign i = s0 & (~s1) & (~s2) & (~s3);
    assign j = s0 & (~s1) & (~s2) & s3;
    assign k = s0 & (~s1) & s2 & (~s3);
    assign l = s0 & (~s1) & s2 & s3;
    assign m = s0 & s1 & (~s2) & (~s3);
    assign n = s0 & s1 & (~s2) & s3;
    assign o = s0 & s1 & s2 & (~s3);
    assign p = s0 & s1 & s2 & s3;
endmodule
