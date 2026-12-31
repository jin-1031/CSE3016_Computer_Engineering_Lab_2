`timescale 1ns/1ps

module bcd_decoder(
    input a0, a1, a2, a3,
    output d1, d2, d3, d4, d5, d6, d7, d8, d9
);
    wire [3:0] digit = {a3, a2, a1, a0};
    wire [9:0] decoded = 10'b1 << digit;
    // 출력선은 십진수 1~9에만 대응한다.
    assign {d9, d8, d7, d6, d5, d4, d3, d2, d1} = decoded[9:1];
endmodule
