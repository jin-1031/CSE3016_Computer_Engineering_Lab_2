`timescale 1ns/1ps

module test;
    integer i;
    reg x, y, z, w;
    wire [3:0] code;
    wire [1:0] ha, hs, fa, fs;
    half_adder u1(x,y,ha[0],ha[1]);
    half_subtractor u2(x,y,hs[0],hs[1]);
    full_adder u3(x,y,z,fa[0],fa[1]);
    full_subtractor u4(x,y,z,fs[0],fs[1]);
    code_converter u5(x,y,z,w,code[3],code[2],code[1],code[0]);

    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            {x,y,z,w} = i; #1;
            if (ha !== x+y || hs !== x-y) $fatal(1,"Half %d",i);
            if (fa !== x+y+z || fs !== x-y-z) $fatal(1,"Full %d",i);
            if (i < 10 && code !== (i < 5 ? i : i+6)) $fatal(1,"2421 %d",i);
        end
        $display("Week06 PASS");
        $finish;
    end
endmodule
