`timescale 1ns/1ps

module bcd(
    input [3:0] a, b,
    input cin,
    output [3:0] sum,
    output cout
);
    wire [3:0] raw;
    wire carry;
    adder_4bit add(cin, a, b, raw, carry);
    // 10 이상이면 6을 더해 하위 네 비트에 일의 자리를 남긴다.
    assign cout = carry | (raw > 4'd9);
    assign sum = cout ? raw + 4'd6 : raw;
endmodule
