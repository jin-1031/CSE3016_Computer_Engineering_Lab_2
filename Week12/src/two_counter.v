`timescale 1ns/1ps

module two_counter(
    input reset, clk, x,
    output reg z,
    output reg [1:0] state
);
    always @(negedge clk) begin
        if (!reset) begin
            state <= 2'd0;
            z <= 1'b0;
        end else if (x) begin
            z <= (state == 2'd3);
            if (state == 2'd3) state <= 2'd0;
            else state <= state + 1'b1;
        end else begin
            z <= 1'b0;
        end
    end
endmodule
