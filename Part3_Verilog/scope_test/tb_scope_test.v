`timescale 1ns/1ps
// Steps scope_test through all 8 tests (5 us each) and reports PASS/FAIL.
module tb_scope_test;
    reg         clk = 1'b0;
    reg  [2:0]  sw  = 3'd0;
    wire [3:0]  servo;
    wire [15:0] led;

    scope_test dut (.clk(clk), .sw(sw), .servo(servo), .led(led));

    always #5 clk = ~clk;   // 100 MHz

    integer i;
    initial begin
        for (i = 0; i < 8; i = i + 1) begin
            sw = i;
            #5000;
            $display("RES test %0d: PASS=%0d FAIL=%0d", i, led[15], led[14]);
        end
        $finish;
    end
endmodule
