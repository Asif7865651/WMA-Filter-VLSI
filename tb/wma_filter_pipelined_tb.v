`timescale 1ns/1ps

module wma_filter_pipelined_tb;
    reg clk;
    reg rst;
    reg [7:0] x_in;
    wire [7:0] y_out;

    // Instantiate the PIPELINED filter
    wma_filter_pipelined uut (
        .clk(clk),
        .rst(rst),
        .x_in(x_in),
        .y_out(y_out)
    );

    // Clock generation (10ns period)
    always #5 clk = ~clk;

    initial begin
        $dumpfile("simulation_pipelined.vcd");
        $dumpvars(0, wma_filter_pipelined_tb);

        clk = 0;
        rst = 1;
        x_in = 0;
        #20 rst = 0;

        // Apply same test vectors
        #10 x_in = 8'h28;  // 40 in decimal
        #10 x_in = 8'h50;  // 80 in decimal (The Spike)
        #10 x_in = 8'h28;
        #10 x_in = 8'h00;
        
        #100 $finish;
    end
endmodule