module wma_folded (
    input wire clk,      // Fast clock (3x speed)
    input wire rst,
    input wire [7:0] x_in,
    output reg [7:0] y_out
);
    reg [1:0] state;
    reg [7:0] x0, x1, x2;
    reg [9:0] accumulator;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= 0;
            accumulator <= 0;
            {x0, x1, x2} <= 0;
        end else begin
            case (state)
                2'd0: begin // Process Tap 0
                    x0 <= x_in;
                    accumulator <= x_in; // 1 * x[n]
                    state <= 2'd1;
                end
                2'd1: begin // Process Tap 1
                    accumulator <= accumulator + (x1 << 1); // + 2 * x[n-1]
                    state <= 2'd2;
                end
                2'd2: begin // Process Tap 2
                    y_out <= (accumulator + x2) >> 2; // + 1 * x[n-2] and Divide
                    // Shift registers for next full sample
                    x2 <= x1;
                    x1 <= x0;
                    state <= 2'd0;
                end
            endcase
        end
    end
endmodule