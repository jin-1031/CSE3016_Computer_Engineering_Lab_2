`timescale 1ns/1ps

module sd_mealy(
    input clk, reset, x,
    output reg z,
    output reg [3:0] sequence
);
    wire [3:0] next_bits = {sequence[2:0], x};
    always @(negedge clk) begin
        if (!reset) begin
            sequence <= 4'd0;
            z <= 1'b0;
        end else begin
            sequence <= next_bits;
            z <= (next_bits == 4'b1101);
        end
    end
endmodule
