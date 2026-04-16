`timescale 1ns/1ps

module wma_filter_tb;
    reg clk;
    reg rst;
    reg [7:0] x_in;
    wire [7:0] y_out;

    // Instantiate the filter
    wma_filter uut (
        .clk(clk),
        .rst(rst),
        .x_in(x_in),
        .y_out(y_out)
    );

    // Generation of Clock
    always #5 clk = ~clk;

    initial begin
        // Setup for GTKWave
        $dumpfile("simulation.vcd");
        $dumpvars(0, wma_filter_tb);

        // Initialize
        clk = 0;
        rst = 1;
        x_in = 0;
        #20 rst = 0;

        // Apply Test Vectors (Simulating a step and then noise)
        #10 x_in = 8'd40;  // Input steps to 40
        #10 x_in = 8'd40;
        #10 x_in = 8'd80;  // Sudden spike (noise)
        #10 x_in = 8'd40;
        #10 x_in = 8'd40;
        #10 x_in = 8'd0;
        
        #100 $finish;
    end
endmodule