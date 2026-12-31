`timescale 1ns/1ps

module test;
    integer i;
    reg clk, reset, x;
    wire m4, q4, m5, q5;
    wire [3:0] a,b;
    wire [4:0] c,d;
    integer j, history;
    sd_mealy u1(clk,reset,x,m4,a);
    sd_moore u2(clk,reset,x,q4,b);
    mealy2 u3(clk,reset,x,m5,c);
    moore2 u4(clk,reset,x,q5,d);

    task tick;
        input run, bit_in;
        begin
            clk = 1; reset = run; x = bit_in; #2;
            clk = 0; #1;
            if (!run) history = 0;
            else history = history*2 + bit_in;
            if (a !== history[3:0] || b !== a || c !== history[4:0] || d !== c)
                $fatal(1,"history=%b",history);
            if (m4 !== (history[3:0]==4'b1101) || q4 !== (history[4:1]==4'b1101) ||
                m5 !== (history[4:0]==5'b10101) || q5 !== (history[5:1]==5'b10101))
                $fatal(1,"stream=%b position=%d",i[7:0],j);
        end
    endtask

    initial begin
        for (i = 0; i < 256; i = i+1) begin
            tick(0,1);
            for (j = 7; j >= 0; j = j-1) tick(1,i[j]);
            // 마지막 입력에 대한 Moore 출력까지 확인한다.
            tick(1,0);
        end
        $display("Week14 PASS");
        $finish;
    end
endmodule
