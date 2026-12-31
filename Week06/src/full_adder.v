`timescale 1ns/1ps

module full_adder(
    input a, b, cin,
    output c, cout
);
    assign c = (a ^ b) ^ cin;
    assign cout = (a & b) | ((a ^ b) & cin);
endmodule
