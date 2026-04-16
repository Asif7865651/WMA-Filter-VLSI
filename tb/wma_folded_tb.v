`timescale 1ns/1ps

module wma_folded_tb;
    reg clk;
    reg rst;
    reg [7:0] x_in;
    wire [7:0] y_out;

    // Instantiate the Folded filter
    wma_folded uut (
        .clk(clk),
        .rst(rst),
        .x_in(x_in),
        .y_out(y_out)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("folded.vcd");
        $dumpvars(0, wma_folded_tb);

        clk = 0;
        rst = 1;
        x_in = 0;
        #20 rst = 0;

        // In a folded design (N=3), we provide an input 
        // and wait 3 cycles for the FSM to process it.
        
        x_in = 8'h28; #30; // Input 40 (held for 3 cycles)
        x_in = 8'h50; #30; // Input 80 (The Spike)
        x_in = 8'h28; #30; // Input 40
        x_in = 8'h00; #30;
        
        #100 $finish;
    end
endmodule