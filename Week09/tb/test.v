`timescale 1ns/1ps

module test;
    integer i;
    reg [3:0] x;
    reg [1:0] sel;
    wire [3:0] hi, lo, split;
    wire [15:0] decoded;
    wire [9:1] decimal;
    wire [1:0] enc, pri;
    wire na, selected;
    high_decoder h(sel[1],sel[0],hi[0],hi[1],hi[2],hi[3]);
    low_decoder l(sel[1],sel[0],lo[0],lo[1],lo[2],lo[3]);
    encoder e(x[0],x[1],x[2],x[3],enc[1],enc[0]);
    priority_encoder pe(x[3],x[2],x[1],x[0],pri[1],pri[0],na);
    mux m(x[0],x[1],x[2],x[3],sel[0],sel[1],selected);
    demux dm(sel[1],sel[0],x[0],split[0],split[1],split[2],split[3]);
    bcd_decoder b(x[0],x[1],x[2],x[3],decimal[1],decimal[2],decimal[3],decimal[4],
                  decimal[5],decimal[6],decimal[7],decimal[8],decimal[9]);
    decoder16 d(x[3],x[2],x[1],x[0],decoded[0],decoded[1],decoded[2],decoded[3],
                decoded[4],decoded[5],decoded[6],decoded[7],decoded[8],decoded[9],
                decoded[10],decoded[11],decoded[12],decoded[13],decoded[14],decoded[15]);

    initial begin
        for (i = 0; i < 64; i = i + 1) begin
            {x,sel} = i; #1;
            if (hi !== (4'b1 << sel) || lo !== ~hi) $fatal(1,"Decoder %d",i);
            if (decoded !== (16'b1 << x)) $fatal(1,"Decoder16 %d",i);
            if (decimal !== decoded[9:1]) $fatal(1,"BCD %d",i);
            if (x == hi && enc !== sel) $fatal(1,"Encoder %d",i);
            if (na !== (x==0) || pri !== (x>=8 ? 3 : x>=4 ? 2 : x>=2 ? 1 : 0))
                $fatal(1,"Priority %d",i);
            if (selected !== x[sel] || split !== (x[0] ? hi : 4'b0)) $fatal(1,"MUX %d",i);
        end
        $display("Week09 PASS");
        $finish;
    end
endmodule
