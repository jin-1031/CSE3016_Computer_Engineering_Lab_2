`timescale 1ns/1ps

module test;
    integer i;
    reg [3:0] digit;
    wire [6:0] seg;
    wire dp, enable;
    reg [6:0] expected [0:15];
    segment_display dut(digit[3],digit[2],digit[1],digit[0],
                        seg[6],seg[5],seg[4],seg[3],seg[2],seg[1],seg[0],dp,enable);

    initial begin
        expected[0] = 7'b1111110;
        expected[1] = 7'b0110000;
        expected[2] = 7'b1101101;
        expected[3] = 7'b1111001;
        expected[4] = 7'b0110011;
        expected[5] = 7'b1011011;
        expected[6] = 7'b1011111;
        expected[7] = 7'b1110000;
        expected[8] = 7'b1111111;
        expected[9] = 7'b1110011;
        expected[10] = 7'b1110111;
        expected[11] = 7'b0011111;
        expected[12] = 7'b1001110;
        expected[13] = 7'b0111101;
        expected[14] = 7'b1001111;
        expected[15] = 7'b1000111;
        for (i = 0; i < 16; i = i + 1) begin
            digit = i; #1;
            if (seg !== expected[i] || {dp,enable} !== 2'b11)
                $fatal(1,"digit %h: %b != %b",digit,seg,expected[i]);
        end
        $display("Week08 PASS");
        $finish;
    end
endmodule
