`timescale 1ns/1ps

module code_converter(
    input x, y, z, w,
    output a, b, c, d
);
    assign a = x | (y&w) | (y&z);
    assign b = x | (y&(~z)&(~w)) | (y&z);
    assign c = x | (y&(~z)&w) | ((~y)&z);
    assign d = w;
endmodule
