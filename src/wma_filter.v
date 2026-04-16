module wma_filter (
    input wire clk,
    input wire rst,
    input wire [7:0] x_in,  // 8-bit input data
    output wire [7:0] y_out // 8-bit filtered output
);

    // Registers to store past samples
    reg [7:0] x1, x2;

    // Internal wires for weighted sum (increased bit-width to prevent overflow)
    // 1*x + 2*x + 1*x can be up to 4 * 255 = 1020 (requires 10 bits)
    wire [9:0] weighted_sum;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            x1 <= 8'd0;
            x2 <= 8'd0;
        end else begin
            x1 <= x_in; // Shift register: current becomes x[n-1]
            x2 <= x1;   // x[n-1] becomes x[n-2]
        end
    end

    // Combinational Logic for the weighted average
    // Using bit-shifts: (x_in) + (x1 << 1) + (x2)
    assign weighted_sum = x_in + (x1 << 1) + x2;

    // Divide by 4 (Right shift by 2) to get final average
    assign y_out = weighted_sum >> 2;

endmodule