`timescale 1ns/1ps

module test;
    integer i;
    reg reset, clk, x;
    wire [3:0] shifted, ring, number;
    wire [6:0] display;
    wire enabled;
    reg [3:0] history;
    integer steps, count;
    sr a(reset,clk,x,shifted);
    rc b(reset,clk,ring);
    udc c(reset,clk,x,number,display,enabled);

    task tick;
        input run, bit_in;
        begin
            clk = 1; reset = run; x = bit_in; #2;
            clk = 0; #1;
            if (!run) begin
                history = 0; steps = 0; count = 0;
            end else begin
                history = history/2 + bit_in*8;
                steps = steps + 1;
                count = (count + (bit_in ? 1 : 15)) % 16;
            end
            if (shifted !== history || ring !== (8 >> (steps%4)) || number !== count)
                $fatal(1,"shift=%b ring=%b count=%d",shifted,ring,number);
            if (enabled !== 1'b1 || display !== (!run ? 7'd0 : bit_in ? 7'h3e : 7'h5e))
                $fatal(1,"display=%b",display);
        end
    endtask

    initial begin
        tick(0,1);
        for (i = 0; i < 20; i = i+1) tick(1,0);
        for (i = 0; i < 24; i = i+1) tick(1,1);
        for (i = 0; i < 16; i = i+1) tick(1,i%2);
        tick(0,0);
        $display("Week13 PASS");
        $finish;
    end
endmodule
