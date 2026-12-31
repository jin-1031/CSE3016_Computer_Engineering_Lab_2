`timescale 1ns/1ps

module mealy2(
    input clk, reset, x,
    output reg z,
    output reg [4:0] sequence
);
    wire [4:0] next_bits = {sequence[3:0], x};
    always @(negedge clk) begin
        if (!reset) begin
            sequence <= 5'd0;
            z <= 1'b0;
        end else begin
            sequence <= next_bits;
            z <= (next_bits == 5'b10101);
        end
    end
endmodule
