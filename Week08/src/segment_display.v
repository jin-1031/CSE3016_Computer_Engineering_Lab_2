`timescale 1ns/1ps

module segment_display(
    input a, b, c, d,
    output A, B, C, D, E, F, G, Dp, outw
);
    assign A = (~b)&(~d) | (~a)&c | a&(~d) | ~(a^b^c^d);
    assign B = (~a)&(~b) | (~b)&(~d) | (~a)&(~c)&(~d) | a&(~c)&d | (~a)&c&d;
    assign C = (~a)&(~c) | (~a)&b | (~c)&d | a&(~b) | (~a)&d;
    assign D = (~b)&c&d | b&(~c)&d | (~a)&(~b)&(~d) | a&(~c)&(~d) | b&c&(~d);
    assign E = a&b | a&c | c&(~d) | (~b)&(~d);
    assign F = (~c)&(~d) | a&(~b) | a&c | b&(~d) | (~a)&b&(~c);
    assign G = a&(~b) | (~b)&c | (~a)&b&(~c) | a&d | c&(~d);
    assign Dp = 1;
    assign outw = 1;
endmodule
