`timescale 1ns/1ps
// Runs boolean_bist through one full sweep, then checks that an injected
// fault is caught.
module tb_boolean_bist;
    reg         clk = 1'b0;
    reg  [15:0] sw  = 16'd0;
    reg  [3:0]  btn = 4'd0;
    wire [15:0] led;

    boolean_bist dut (.clk(clk), .sw(sw), .btn(btn), .led(led));

    always #5 clk = ~clk;   // 100 MHz

    initial begin
        btn[3] = 1'b1;              // reset
        repeat (10) @(posedge clk);
        btn[3] = 1'b0;

        wait (led[14] || led[13]);  // PASS or FAIL
        repeat (5) @(posedge clk);
        $display("RES sweep of 262144 vectors: PASS=%0d FAIL=%0d at %0t ns",
                 led[14], led[13], $time);

        btn[2] = 1'b1;              // inject a fault
        repeat (20) @(posedge clk);
        $display("RES fault injected: PASS=%0d FAIL=%0d (expect PASS=0 FAIL=1)",
                 led[14], led[13]);

        btn[2] = 1'b0; btn[3] = 1'b1; // reset clears FAIL
        repeat (10) @(posedge clk);
        btn[3] = 1'b0;
        repeat (5) @(posedge clk);
        $display("RES after reset: PASS=%0d FAIL=%0d (expect 0 0)", led[14], led[13]);
        $finish;
    end
endmodule
