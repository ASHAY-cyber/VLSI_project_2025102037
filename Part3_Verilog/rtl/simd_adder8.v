`timescale 1ns/1ps
module carry_gate (
    input  wire c_in,
    input  wire simd_mode,
    output wire c_out
);
    assign c_out = c_in & ~simd_mode;
endmodule


module simd_adder8 (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    input  wire       simd_mode,
    output wire [7:0] sum,
    output wire       cout,
    output wire       cout_lo
);
    wire c_mid;

    cla4       u_cla0 (.a(a[3:0]), .b(b[3:0]), .cin(cin),   .sum(sum[3:0]), .cout(cout_lo));
    carry_gate u_gate (.c_in(cout_lo), .simd_mode(simd_mode), .c_out(c_mid));
    cla4       u_cla1 (.a(a[7:4]), .b(b[7:4]), .cin(c_mid), .sum(sum[7:4]), .cout(cout));
endmodule


module cla8_direct (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    output wire [7:0] sum,
    output wire       cout
);
    wire c_mid;

    cla4 u_cla0 (.a(a[3:0]), .b(b[3:0]), .cin(cin),   .sum(sum[3:0]), .cout(c_mid));
    cla4 u_cla1 (.a(a[7:4]), .b(b[7:4]), .cin(c_mid), .sum(sum[7:4]), .cout(cout));
endmodule


module simd_adder8_reg (
    input  wire       clk,
    input  wire       rst,
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    input  wire       simd_mode,
    output reg  [7:0] sum,
    output reg        cout,
    output reg        cout_lo
);
    reg  [7:0] a_q, b_q;
    reg        cin_q, mode_q;
    wire [7:0] s_d;
    wire       c_d, clo_d;

    simd_adder8 u_add (.a(a_q), .b(b_q), .cin(cin_q), .simd_mode(mode_q), .sum(s_d), .cout(c_d), .cout_lo(clo_d));

    always @(posedge clk) begin
        if (rst) begin
            a_q <= 8'd0; b_q <= 8'd0; cin_q <= 1'b0; mode_q <= 1'b0;
            sum <= 8'd0; cout <= 1'b0; cout_lo <= 1'b0;
        end else begin
            a_q <= a; b_q <= b; cin_q <= cin; mode_q <= simd_mode;
            sum <= s_d; cout <= c_d; cout_lo <= clo_d;
        end
    end
endmodule
