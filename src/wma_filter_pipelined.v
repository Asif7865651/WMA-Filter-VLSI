module wma_filter_pipelined (
    input wire clk,
    input wire rst,
    input wire [7:0] x_in,
    output reg [7:0] y_out // Changed to reg for the final pipeline stage
);

    // Stage 1: Input registers (Shift Register)
    reg [7:0] x1, x2;
    
    // Stage 2: Pipeline registers for partial products/sums
    reg [9:0] pipeline_sum;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            x1 <= 8'd0;
            x2 <= 8'd0;
            pipeline_sum <= 10'd0;
            y_out <= 8'd0;
        end else begin
            // --- Stage 1: Shift Data ---
            x1 <= x_in;
            x2 <= x1;

            // --- Stage 2: Compute and Buffer the Sum ---
            // This register breaks the path between the adders and the output
            pipeline_sum <= x_in + (x1 << 1) + x2;

            // --- Stage 3: Final Output Register ---
            // Dividing and storing the result
            y_out <= pipeline_sum >> 2;
        end
    end

endmodule