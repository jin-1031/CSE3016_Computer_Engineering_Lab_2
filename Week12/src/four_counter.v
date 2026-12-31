`timescale 1ns/1ps

module four_counter(
    input reset, clk, x,
    output reg z,
    output reg [3:0] state
);
    always @(negedge clk) begin
        if (!reset) begin
            state <= 4'd0;
            z <= 1'b0;
        end else if (x) begin
            z <= (state == 4'd9);
            if (state == 4'd9) state <= 4'd0;
            else state <= state + 1'b1;
        end else begin
            z <= 1'b0;
        end
    end
endmodule
