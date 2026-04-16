module wma_unfolded (
    input wire clk,
    input wire rst,
    input wire [7:0] x0, // Sample x[2n]
    input wire [7:0] x1, // Sample x[2n+1]
    output wire [7:0] y0, // Output y[2n]
    output wire [7:0] y1  // Output y[2n+1]
);
    // Registers to store state across parallel cycles
    reg [7:0] x_prev1, x_prev2;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            x_prev1 <= 0;
            x_prev2 <= 0;
        end else begin
            x_prev1 <= x1; // The latest sample from this pair becomes the history for next
            x_prev2 <= x0; 
        end
    end

    // Parallel Logic for y[2n]
    // y[2n] uses current x0, and previous samples x_prev1, x_prev2
    assign y0 = (x0 + (x_prev1 << 1) + x_prev2) >> 2;

    // Parallel Logic for y[2n+1]
    // y[2n+1] uses current x1, current x0, and previous x_prev1
    assign y1 = (x1 + (x0 << 1) + x_prev1) >> 2;

endmodule