`timescale 1ns/1ps

module d_l(
    input d, e,
    output reg q,
    output qn
);
    assign qn = ~q;
    always @* begin
        if (e) q <= d;
    end
endmodule
