`timescale 1ns/1ps
module tb_cla4;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] sum;
    wire       cout;

    reg        clk, rst;
    reg  [3:0] ra, rb;
    reg        rcin;
    wire [3:0] rsum;
    wire       rcout;

    integer i, err, rerr, checked;
    reg [4:0] exp_q [0:2];

    cla4     dut  (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));
    cla4_reg rdut (.clk(clk), .rst(rst), .a(ra), .b(rb), .cin(rcin), .sum(rsum), .cout(rcout));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("tb_cla4.vcd");
        $dumpvars(0, tb_cla4);
        err = 0;
        for (i = 0; i < 512; i = i + 1) begin
            {a, b, cin} = i[8:0];
            #1;
            if ({cout, sum} !== a + b + cin) begin
                err = err + 1;
                $display("FAIL comb a=%0d b=%0d cin=%0d got %0d expected %0d", a, b, cin, {cout, sum}, a + b + cin);
            end
        end
        $display("RES cla4 combinational: 512 vectors, %0d errors", err);

        a = 4'b1111; b = 4'b0000; cin = 0; #1;
        $display("RES item9 vector a=1111 b=0000 cin=0 -> sum=%b cout=%b", sum, cout);
        cin = 1; #1;
        $display("RES item9 vector a=1111 b=0000 cin=1 -> sum=%b cout=%b", sum, cout);

        clk = 0; rst = 1; ra = 0; rb = 0; rcin = 0; rerr = 0; checked = 0;
        @(negedge clk); @(negedge clk);
        rst = 0;
        for (i = 0; i < 514; i = i + 1) begin
            {ra, rb, rcin} = (i * 37) % 512;
            @(posedge clk);
            exp_q[2] = exp_q[1];
            exp_q[1] = exp_q[0];
            exp_q[0] = ra + rb + rcin;
            #1;
            if (i >= 2) begin
                checked = checked + 1;
                if ({rcout, rsum} !== exp_q[1]) begin
                    rerr = rerr + 1;
                    $display("FAIL reg cycle %0d got %0d expected %0d", i, {rcout, rsum}, exp_q[1]);
                end
            end
            @(negedge clk);
        end
        $display("RES cla4_reg registered: %0d cycles checked (result one clock after sampling), %0d errors", checked, rerr);
        $finish;
    end
endmodule
