`timescale 1ns/1ps

module test;
    integer i;
    reg a, b, c, d, p;
    wire even, odd, err_e, err_o, gt, eq, lt;
    integer ones;
    parity_bit_generator_even g1(a,b,c,d,even);
    parity_bit_generator_odd g2(a,b,c,d,odd);
    parity_bit_checker_even c1(a,b,c,d,p,err_e);
    parity_bit_checker_odd c2(a,b,c,d,p,err_o);
    two_bit_binary_comparator cmp(a,b,c,d,gt,eq,lt);

    initial begin
        for (i = 0; i < 32; i = i + 1) begin
            {a,b,c,d,p} = i; #1;
            ones = a+b+c+d;
            if ({even,odd} !== {ones[0],~ones[0]}) $fatal(1,"Parity %d",i);
            if ({err_e,err_o} !== {p!=even,p!=odd}) $fatal(1,"Check %d",i);
            if ({gt,eq,lt} !== {{a,b}>{c,d},{a,b}=={c,d},{a,b}<{c,d}}) $fatal(1,"Comparator %d",i);
        end
        $display("Week07 PASS");
        $finish;
    end
endmodule
