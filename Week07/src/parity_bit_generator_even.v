`timescale 1ns/1ps

module parity_bit_generator_even(
    input a, b, c, d,
    output p
);
    assign p = a^b^c^d;
endmodule
