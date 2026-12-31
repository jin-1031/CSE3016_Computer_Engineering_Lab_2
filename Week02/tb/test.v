`timescale 1ns/1ps

module test;
    integer i;
    reg a;
    wire y, yn;
    b buffer_gate(a, y);
    inv inverter(a, yn);

    initial begin
        for (i = 0; i < 2; i = i + 1) begin
            a = i; #1;
            if ({y, yn} !== {a, ~a}) $fatal(1, "a=%b", a);
        end
        $display("Week02 PASS");
        $finish;
    end
endmodule
