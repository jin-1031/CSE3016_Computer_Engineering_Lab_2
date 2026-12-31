`timescale 1ns/1ps

module sub_4bit(
    input bin,
    input [3:0] A, B,
    output [3:0] d,
    output bout
);
    wire [4:0] borrow;
    assign borrow[0] = bin;
    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : stage
            assign d[i] = A[i] ^ B[i] ^ borrow[i];
            assign borrow[i+1] = (~A[i] & B[i]) | (~(A[i] ^ B[i]) & borrow[i]);
        end
    endgenerate
    assign bout = borrow[4];
endmodule
