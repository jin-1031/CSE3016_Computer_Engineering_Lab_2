`timescale 1ns/1ps

module test;
    integer i;
    reg a, b, c, d;
    wire [1:0] and3, or3;
    wire [2:0] and4, or4;
    threeand u1(a,b,c,and3[1],and3[0]);
    threeor u2(a,b,c,or3[1],or3[0]);
    FourAnd u3(a,b,c,d,and4[2],and4[1],and4[0]);
    FourOr u4(a,b,c,d,or4[2],or4[1],or4[0]);

    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            {a,b,c,d} = i; #1;
            if (and4 !== {a&b, a&b&c, a&b&c&d} || and3 !== and4[2:1]) $fatal(1,"AND %d",i);
            if (or4 !== {a|b, a|b|c, a|b|c|d} || or3 !== or4[2:1]) $fatal(1,"OR %d",i);
        end
        $display("Week03 PASS");
        $finish;
    end
endmodule
