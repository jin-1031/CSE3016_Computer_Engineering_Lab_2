`timescale 1ns/1ps

module test;
    integer i;
    reg a, b, c, d;
    wire [2:0] n, r, x, y;
    NAND u1(a,b,c,d,n[2],n[1],n[0]);
    NOR  u2(a,b,c,d,r[2],r[1],r[0]);
    XOR  u3(a,b,c,d,x[2],x[1],x[0]);
    AOI  u4(a,b,c,d,y[2],y[1],y[0]);

    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            {a,b,c,d} = i; #50;
            if (n !== {~(a&b), (a&b)|~c, (~(a&b)&c)|~d}) $fatal(1,"NAND %d",i);
            if (r !== {~(a|b), (a|b)&~c, (~(a|b)|c)&~d}) $fatal(1,"NOR %d",i);
            if (x !== {a^b, a^b^c, a^b^c^d}) $fatal(1,"XOR %d",i);
            if (y !== {a&b, c&d, ~(a&b) & ~(c&d)}) $fatal(1,"AOI %d",i);
        end
        $display("Week04 PASS");
        $finish;
    end
endmodule
