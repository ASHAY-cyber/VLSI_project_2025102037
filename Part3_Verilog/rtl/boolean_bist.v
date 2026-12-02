`timescale 1ns/1ps
// self test - sweeps all inputs and checks outputs
// sw0 slow mode, sw1 show inputs, btn2 inject fault, btn3 reset
// led14 PASS, led13 FAIL
module boolean_bist (
    input  wire        clk,
    input  wire [15:0] sw,
    input  wire [3:0]  btn,
    output wire [15:0] led
);
    // sync switches/buttons
    reg [1:0] sw_s0 = 2'd0, sw_s1 = 2'd0;
    reg [1:0] btn_s0 = 2'd0, btn_s1 = 2'd0;
    always @(posedge clk) begin
        sw_s0  <= sw[1:0];   sw_s1  <= sw_s0;
        btn_s0 <= btn[3:2];  btn_s1 <= btn_s0;
    end
    wire slow    = sw_s1[0];
    wire show_in = sw_s1[1];
    wire inject  = btn_s1[0];
    wire rst     = btn_s1[1];

    // slow step ~1.5 Hz
    reg [25:0] div = 26'd0;
    always @(posedge clk) div <= div + 1'b1;
    wire step = slow ? (div == 26'd0) : 1'b1;

    // vec = {mode, cin, b, a}
    reg [17:0] vec = 18'd0;
    always @(posedge clk)
        if (rst)       vec <= 18'd0;
        else if (step) vec <= vec + 1'b1;

    wire [7:0] sum;
    wire       cout, cout_lo;

    simd_adder8_reg u_add (
        .clk(clk), .rst(rst),
        .a(vec[7:0]), .b(vec[15:8]), .cin(vec[16]), .simd_mode(vec[17]),
        .sum(sum), .cout(cout), .cout_lo(cout_lo)
    );

    // adder output is 2 clocks late
    reg [17:0] vec_d1 = 18'd0, vec_d2 = 18'd0;
    always @(posedge clk) begin
        vec_d1 <= rst ? 18'd0 : vec;
        vec_d2 <= rst ? 18'd0 : vec_d1;
    end

    wire [7:0] a    = vec_d2[7:0];
    wire [7:0] b    = vec_d2[15:8];
    wire       cin  = vec_d2[16];
    wire       mode = vec_d2[17];

    // expected result
    wire [4:0] lo   = a[3:0] + b[3:0] + cin;
    wire [4:0] hi   = a[7:4] + b[7:4] + (mode ? 1'b0 : lo[4]);
    wire [9:0] want = {hi[4], lo[4], hi[3:0], lo[3:0]} ^ {9'd0, inject};
    wire [9:0] got  = {cout, cout_lo, sum};

    reg fail = 1'b0, done = 1'b0;
    always @(posedge clk) begin
        if (rst) begin
            fail <= 1'b0;
            done <= 1'b0;
        end else begin
            if (got != want) fail <= 1'b1;
            if (&vec_d2)     done <= 1'b1;
        end
    end

    wire [15:0] result_view = {1'b0, done & ~fail, fail, div[25],
                               cin, mode, cout, cout_lo, sum};
    assign led = show_in ? vec_d2[15:0] : result_view;
endmodule
