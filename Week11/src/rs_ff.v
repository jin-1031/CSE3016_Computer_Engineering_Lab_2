`timescale 1ns/1ps

module rs_ff(
    input clk, s, r, CLR,
    output reg q,
    output qn
);
    assign qn = ~q;
    always @(negedge clk) begin
        if (CLR) q <= 1'b0;
        else case ({s, r})
            2'b01: q <= 1'b0;
            2'b10: q <= 1'b1;
            2'b11: q <= 1'bx; // 금지 입력
            default: q <= q;
        endcase
    end
endmodule
