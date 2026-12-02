`timescale 1ns/1ps
module tb_simd8;
    reg  [7:0] a, b;
    reg        cin, mode;
    wire [7:0] sum, bsum;
    wire       cout, cout_lo, bcout;

    integer i, e0, e1, eb, n;
    reg [8:0] exp8;
    reg [4:0] explo, exphi;

    reg        clk, rst;
    reg  [7:0] ra, rb;
    reg        rcin, rmode;
    wire [7:0] rsum;
    wire       rcout, rcout_lo;
    integer    rerr, checked, m0, m1;
    reg [9:0]  exp_q [0:1];

    simd_adder8_reg rdut (.clk(clk), .rst(rst), .a(ra), .b(rb), .cin(rcin), .simd_mode(rmode),
                          .sum(rsum), .cout(rcout), .cout_lo(rcout_lo));

    always #5 clk = ~clk;

    function [9:0] expect10;
        input       md;
        input [7:0] x, y;
        input       c;
        reg   [4:0] lo, hi;
        reg   [8:0] full;
        begin
            lo = x[3:0] + y[3:0] + c;
            hi = x[7:4] + y[7:4];
            full = x + y + c;
            if (md) expect10 = {lo[4], hi[4], hi[3:0], lo[3:0]};
            else    expect10 = {lo[4], full};
        end
    endfunction

    simd_adder8 dut  (.a(a), .b(b), .cin(cin), .simd_mode(mode), .sum(sum), .cout(cout), .cout_lo(cout_lo));
    cla8_direct base (.a(a), .b(b), .cin(cin), .sum(bsum), .cout(bcout));

    task show;
        input [8*24-1:0] name;
        begin
            #1;
            $display("RES %0s mode=%0d a=%h b=%h cin=%0d -> sum=%h cout=%0d cout_lo=%0d", name, mode, a, b, cin, sum, cout, cout_lo);
        end
    endtask

    initial begin
        $dumpfile("tb_simd8.vcd");
        $dumpvars(0, tb_simd8);
        e0 = 0; e1 = 0; eb = 0; n = 0;
        for (i = 0; i < 131072; i = i + 1) begin
            {a, b, cin} = i[16:0];
            mode = 0; #1;
            exp8 = a + b + cin;
            if ({cout, sum} !== exp8) e0 = e0 + 1;
            if ({bcout, bsum} !== exp8) eb = eb + 1;
            mode = 1; #1;
            explo = a[3:0] + b[3:0] + cin;
            exphi = a[7:4] + b[7:4];
            if ({cout_lo, sum[3:0]} !== explo || {cout, sum[7:4]} !== exphi) e1 = e1 + 1;
            n = n + 1;
        end
        $display("RES exhaustive: %0d (a,b,cin) combinations per mode", n);
        $display("RES mode 0 (8-bit) errors: %0d", e0);
        $display("RES mode 1 (dual 4-bit) errors: %0d", e1);
        $display("RES baseline cla8_direct errors: %0d", eb);

        mode = 0; a = 8'hFF; b = 8'h00; cin = 0; show("worst-case carry");
        cin = 1; show("worst-case carry");
        mode = 1; cin = 0; show("same inputs, dual 4-bit");
        cin = 1; show("same inputs, dual 4-bit");
        mode = 0; a = 8'h0F; b = 8'h01; cin = 0; show("nibble carry");
        mode = 1; show("nibble carry blocked");
        mode = 0; a = 8'h7A; b = 8'h96; cin = 0; show("random");
        mode = 1; show("random");

        clk = 0; rst = 1; ra = 0; rb = 0; rcin = 0; rmode = 0; rerr = 0; checked = 0; m0 = 0; m1 = 0;
        @(negedge clk); @(negedge clk);
        rst = 0;
        for (i = 0; i < 514; i = i + 1) begin
            {ra, rb, rcin} = (i * 7919) % 131072;
            rmode = (i / 8) % 2;
            @(posedge clk);
            exp_q[1] = exp_q[0];
            exp_q[0] = expect10(rmode, ra, rb, rcin);
            #1;
            if (i >= 2) begin
                checked = checked + 1;
                if (((i - 1) / 8) % 2) m1 = m1 + 1; else m0 = m0 + 1;
                if ({rcout_lo, rcout, rsum} !== exp_q[1]) begin
                    rerr = rerr + 1;
                    $display("FAIL simd8_reg cycle %0d got %b expected %b", i, {rcout_lo, rcout, rsum}, exp_q[1]);
                end
            end
            @(negedge clk);
        end
        $display("RES simd_adder8_reg registered: %0d cycles checked (%0d mode 0, %0d mode 1; result one clock after sampling, sum, cout and cout_lo), %0d errors", checked, m0, m1, rerr);
        $finish;
    end
endmodule
