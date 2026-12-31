`timescale 1ns/1ps

module parity_bit_checker_even(
    input a, b, c, d, p,
    output e
);
    assign e = a^b^c^d^p;
endmodule
