`timescale 1ns/1ps

module test;
    integer i;
    reg a, b, c;
    wire u, v, w, t, p, q, r, s, eq, ne, gt, lt;
    de_morgan_1_a d1(a,b,u);
    de_morgan_1_b d2(a,b,v);
    de_morgan_2_a d3(a,b,w);
    de_morgan_2_b d4(a,b,t);
    BF_1_A f1(a,b,c,p);
    BF_1_B f2(a,b,c,q);
    BF_2_A f3(a,b,c,r);
    BF_2_B f4(a,b,c,s);
    BIT cmp(a,b,eq,ne,gt,lt);

    initial begin
        for (i = 0; i < 8; i = i + 1) begin
            {a,b,c} = i; #1;
            if ({u,v,w,t} !== {~(a|b),~(a|b),~(a&b),~(a&b)}) $fatal(1,"De Morgan %d",i);
            if ({p,q,r,s} !== {w&~c,w&~c,u|~c,u|~c}) $fatal(1,"Boolean %d",i);
            if ({eq,ne,gt,lt} !== {a==b,a!=b,a>b,a<b}) $fatal(1,"Compare %d",i);
        end
        $display("Week05 PASS");
        $finish;
    end
endmodule
