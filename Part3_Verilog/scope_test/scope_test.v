`timescale 1ns/1ps
// scope test - input toggles at 1 MHz on PMOD B, output on PMOD A
// sw[2:0] selects test, led15 PASS, led14 FAIL
module scope_test (
    input  wire        clk,
    input  wire [2:0]  sw,
    output wire [7:0]  ja,      // output
    output wire [7:0]  jb,      // input
    output wire [15:0] led
);
    reg [2:0] sw_s0 = 3'd0, sw_s1 = 3'd0;
    always @(posedge clk) begin
        sw_s0 <= sw;
        sw_s1 <= sw_s0;
    end
    wire [2:0] test = sw_s1;

    // 1 MHz toggle
    reg [5:0] div = 6'd0;
    reg       t   = 1'b0;
    always @(posedge clk) begin
        if (div == 6'd49) begin
            div <= 6'd0;
            t   <= ~t;
        end else begin
            div <= div + 1'b1;
        end
    end

    // 4 bit CLA
    wire [3:0] cla_sum;
    wire       cla_cout;
    cla4_reg u_cla (
        .clk(clk), .rst(1'b0),
        .a(4'hF), .b(4'h0), .cin(t),
        .sum(cla_sum), .cout(cla_cout)
    );

    // SIMD adder
    reg  [7:0] sa, sb;
    reg        scin, smode;
    always @(*) begin
        case (test)
            3'd2, 3'd3, 3'd4: begin sa = 8'hF8; sb = 8'h08; scin = 1'b0; smode = t;    end
            3'd6, 3'd7:       begin sa = 8'hFF; sb = 8'h00; scin = t;    smode = 1'b1; end
            default:          begin sa = 8'hFF; sb = 8'h00; scin = t;    smode = 1'b0; end
        endcase
    end

    wire [7:0] s_sum;
    wire       s_cout, s_cout_lo;
    simd_adder8_reg u_simd (
        .clk(clk), .rst(1'b0),
        .a(sa), .b(sb), .cin(scin), .simd_mode(smode),
        .sum(s_sum), .cout(s_cout), .cout_lo(s_cout_lo)
    );

    reg o;
    always @(*) begin
        case (test)
            3'd0: o = cla_cout;
            3'd1: o = cla_sum[0];
            3'd2: o = s_sum[4];
            3'd3: o = s_cout;
            3'd4: o = s_cout_lo;
            3'd5: o = s_cout;
            3'd6: o = s_cout;
            default: o = s_cout_lo;
        endcase
    end

    // check (output is 2 clocks late)
    reg [1:0] t_d = 2'd0;
    always @(posedge clk) t_d <= {t_d[0], t};
    wire t2 = t_d[1];

    reg e;
    always @(*) begin
        case (test)
            3'd0: e = t2;
            3'd1: e = ~t2;
            3'd2: e = t2;
            3'd3: e = ~t2;
            3'd4: e = 1'b1;
            3'd5: e = t2;
            3'd6: e = 1'b0;
            default: e = t2;
        endcase
    end

    reg [2:0] test_q = 3'd0;
    reg [3:0] hold   = 4'd15;
    reg       fail   = 1'b0;
    always @(posedge clk) begin
        test_q <= test;
        if (test != test_q) begin
            hold <= 4'd15;
            fail <= 1'b0;
        end else if (hold != 4'd0) begin
            hold <= hold - 1'b1;
        end else if (o != e) begin
            fail <= 1'b1;
        end
    end

    assign ja  = {8{o}};
    assign jb  = {8{t}};
    assign led = {~fail & (hold == 4'd0), fail, 11'd0, test};
endmodule
