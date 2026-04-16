`timescale 1ns/1ps

module wma_unfolded_tb;
    reg clk, rst;
    reg [7:0] x0, x1;
    wire [7:0] y0, y1;

    wma_unfolded uut (.clk(clk), .rst(rst), .x0(x0), .x1(x1), .y0(y0), .y1(y1));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("unfolded.vcd");
        $dumpvars(0, wma_unfolded_tb);
        clk = 0; rst = 1; x0 = 0; x1 = 0;
        #20 rst = 0;
        
        // Feeding two samples at a time
        #10 x0 = 8'd40; x1 = 8'd40; // Cycle 1: x[0], x[1]
        #10 x0 = 8'd80; x1 = 8'd40; // Cycle 2: x[2], x[3] (Spike at x[2])
        #10 x0 = 8'd40; x1 = 8'd0;  // Cycle 3: x[4], x[5]
        
        #50 $finish;
    end
endmodule