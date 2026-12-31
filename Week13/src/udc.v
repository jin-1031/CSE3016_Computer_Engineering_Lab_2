`timescale 1ns/1ps

module udc(
    input reset, clk, x,
    output reg [3:0] state,
    output reg [6:0] display,
    output outw
);
    assign outw = 1'b1;
    always @(negedge clk) begin
        if (!reset) begin
            state <= 4'd0;
            display <= 7'd0;
        end else begin
            state <= x ? state + 1'b1 : state - 1'b1;
            display <= x ? 7'b0111110 : 7'b1011110;
        end
    end
endmodule
