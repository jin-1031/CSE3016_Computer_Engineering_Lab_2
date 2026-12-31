`timescale 1ns/1ps

module test;
    integer i;
    reg clk, clear, d, j, k, r, s, en;
    wire [1:0] plain, gated_nand, gated_nor, latch, data, jk, rs;
    rs_l u1(r,s,plain[1],plain[0]);
    rs_ff_nand u2(en,r,s,gated_nand[1],gated_nand[0]);
    rs_ff_nor u3(en,r,s,gated_nor[1],gated_nor[0]);
    d_l u4(d,en,latch[1],latch[0]);
    d_ff u5(clk,d,clear,data[1],data[0]);
    jk_ff u6(clk,j,k,clear,jk[1],jk[0]);
    rs_ff u7(clk,j,k,clear,rs[1],rs[0]);

    task tick;
        input [1:0] inputs;
        input bit_in;
        input [1:0] expect_jk, expect_rs, expect_d;
        begin
            clk = 1; {j,k} = inputs; d = bit_in; #2;
            clk = 0; #1;
            if (jk !== expect_jk || rs !== expect_rs || data !== expect_d)
                $fatal(1,"JK=%b RS=%b D=%b",jk,rs,data);
        end
    endtask

    initial begin
        en = 1; r = 0; s = 1; d = 1; #2;
        if ({plain,gated_nand,gated_nor,latch} !== 8'b10101010) $fatal(1,"set");
        en = 0; s = 0; #1;
        if (plain !== 2'b10) $fatal(1,"hold");
        r = 1; d = 0; #1;
        if ({plain,gated_nand,gated_nor,latch} !== 8'b01101010) $fatal(1,"disabled");
        en = 1; #1;
        if ({gated_nand,gated_nor,latch} !== 6'b010101) $fatal(1,"reset");

        clear = 1;
        tick(2'b10,1,2'b01,2'b01,2'b01);
        clear = 0;
        clk = 1; #1;
        if ({jk,rs,data} !== 6'b010101) $fatal(1,"rising edge");
        tick(2'b10,1,2'b10,2'b10,2'b10);
        tick(2'b00,0,2'b10,2'b10,2'b01);
        tick(2'b01,1,2'b01,2'b01,2'b10);
        tick(2'b11,1,2'b10,2'bxx,2'b10);
        tick(2'b11,0,2'b01,2'bxx,2'b01);
        clear = 1;
        tick(2'b00,1,2'b01,2'b01,2'b01);
        $display("Week11 PASS");
        $finish;
    end
endmodule
