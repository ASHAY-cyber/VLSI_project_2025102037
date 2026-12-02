`timescale 1ns/1ps
module cla4 (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output wire [3:0] sum,
    output wire       cout
);
    wire [3:0] p, g;
    wire [4:0] c;

    assign p = a ^ b;
    assign g = a & b;

    assign c[0] = cin;
    assign c[1] = g[0] | (p[0] & c[0]);
    assign c[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & c[0]);
    assign c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & c[0]);
    assign c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0])
                | (p[3] & p[2] & p[1] & p[0] & c[0]);

    assign sum  = p ^ c[3:0];
    assign cout = c[4];
endmodule


module cla4_reg (
    input  wire       clk,
    input  wire       rst,
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output reg  [3:0] sum,
    output reg        cout
);
    reg  [3:0] a_q, b_q;
    reg        cin_q;
    wire [3:0] s_d;
    wire       c_d;

    cla4 u_cla (.a(a_q), .b(b_q), .cin(cin_q), .sum(s_d), .cout(c_d));

    always @(posedge clk) begin
        if (rst) begin
            a_q <= 4'd0; b_q <= 4'd0; cin_q <= 1'b0;
            sum <= 4'd0; cout <= 1'b0;
        end else begin
            a_q <= a; b_q <= b; cin_q <= cin;
            sum <= s_d; cout <= c_d;
        end
    end
endmodule
