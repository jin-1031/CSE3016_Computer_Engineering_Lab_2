`timescale 1ns/1ps

module test;
    integer i;
    reg [3:0] a,b;
    reg cin;
    wire [3:0] sum,diff,digit;
    wire carry,borrow,decimal;
    integer total;
    adder_4bit add(cin,a,b,sum,carry);
    sub_4bit sub(cin,a,b,diff,borrow);
    bcd dec(a,b,cin,digit,decimal);

    initial begin
        for (i = 0; i < 512; i = i + 1) begin
            {a,b,cin} = i; #1;
            total = a+b+cin;
            if ({carry,sum} !== total) $fatal(1,"Adder %d",i);
            if ({borrow,diff} !== (a-b-cin)) $fatal(1,"Subtractor %d",i);
            if (a < 10 && b < 10 && (digit !== total%10 || decimal !== total/10))
                $fatal(1,"BCD %d",i);
        end
        $display("Week10 PASS");
        $finish;
    end
endmodule
