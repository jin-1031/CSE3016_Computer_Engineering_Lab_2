`timescale 1ns/1ps

module test;
    integer i;
    reg reset, clk, x;
    wire [1:0] binary;
    wire [3:0] decade, coded;
    wire z2, z10, z24;
    integer count;
    two_counter a(reset,clk,x,z2,binary);
    four_counter b(reset,clk,x,z10,decade);
    four_two_counter c(reset,clk,x,z24,coded);

    task tick;
        input run, enable;
        integer digit;
        begin
            clk = 1; reset = run; x = enable; #2;
            clk = 0; #1;
            if (!run) count = 0;
            else if (enable) count = count+1;
            digit = count % 10;
            if (binary !== count%4 || decade !== digit ||
                coded !== (digit < 5 ? digit : digit+6)) $fatal(1,"count=%d",count);
            if (z2 !== (run && enable && count%4==0) ||
                z10 !== (run && enable && digit==0) || z24 !== z10)
                $fatal(1,"carry count=%d enable=%b",count,enable);
        end
    endtask

    initial begin
        tick(0,1);
        for (i = 0; i < 40; i = i+1) begin
            tick(1,1);
            tick(1,0);
        end
        tick(1,1);
        tick(0,0);
        $display("Week12 PASS");
        $finish;
    end
endmodule
