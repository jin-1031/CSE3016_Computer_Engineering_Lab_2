`timescale 1ns/1ps

module rc(
    input reset, clk,
    output [3:0] state
);
    reg [3:0] ring = 4'b1000;
    assign state = ring;
    always @(negedge clk) begin
        ring <= !reset ? 4'b1000 : {ring[0], ring[3:1]};
    end
endmodule
