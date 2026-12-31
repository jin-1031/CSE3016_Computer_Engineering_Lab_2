`timescale 1ns/1ps

module sr(
    input reset, clk, x,
    output reg [3:0] state
);
    always @(negedge clk) begin
        state <= !reset ? 4'b0000 : {x, state[3:1]};
    end
endmodule
