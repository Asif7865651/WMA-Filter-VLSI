`timescale 1ns/1ps

module wma_retimed_tb;
    reg clk;
    reg rst;
    reg [7:0] x_in;
    wire [7:0] y_out;

    // Instantiate the RETIMED module
    // Ensure the module name here matches the 'module' line in wma_retimed.v
    wma_retimed uut (
        .clk(clk),
        .rst(rst),
        .x_in(x_in),
        .y_out(y_out)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("retimed.vcd");
        $dumpvars(0, wma_retimed_tb);

        clk = 0;
        rst = 1;
        x_in = 0;
        #20 rst = 0;

        // Apply Test Vectors
        #10 x_in = 8'h28; // 40
        #10 x_in = 8'h50; // 80 (Spike)
        #10 x_in = 8'h28; // 40
        #10 x_in = 8'h00; 
        
        #100 $finish;
    end
endmodule