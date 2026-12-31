`timescale 1ns/1ps

module demux(
    input s1, s0, a,
    output o1, o2, o3, o4
);
    assign o1 = a&(~s1)&(~s0);
    assign o2 = a&(~s1)&s0;
    assign o3 = a&s1&(~s0);
    assign o4 = a&s1&s0;
endmodule
