`timescale 1ns/1ps

module adder_4bit(
    input cin,
    input [3:0] a, b,
    output [3:0] s,
    output c
);
    wire [4:0] carry;
    assign carry[0] = cin;
    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : stage
            assign s[i] = a[i] ^ b[i] ^ carry[i];
            assign carry[i+1] = (a[i] & b[i]) | ((a[i] ^ b[i]) & carry[i]);
        end
    endgenerate
    assign c = carry[4];
endmodule
