module wma_retimed (
    input wire clk,
    input wire rst,
    input wire [7:0] x_in,
    output reg [7:0] y_out
);

    // Initial Delay Chain
    reg [7:0] x_reg1, x_reg2;
    
    // Intermediate Retiming Registers 
    // We place these AFTER the weighted values but BEFORE the final sum
    reg [8:0] sum_part1; // stores (x_in + 2*x_reg1)
    reg [7:0] x_delayed; // carries x_reg2 forward to the next stage

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            x_reg1 <= 0;
            x_reg2 <= 0;
            sum_part1 <= 0;
            x_delayed <= 0;
            y_out <= 0;
        end else begin
            // Stage 1: Shift Register
            x_reg1 <= x_in;
            x_reg2 <= x_reg1;

            // Stage 2: Retimed Partial Calculation
            // We do one addition here and store it
            sum_part1 <= x_in + (x_reg1 << 1);
            // We "move" x_reg2 into a register to meet the sum at the same time
            x_delayed <= x_reg2;

            // Stage 3: Final Summation
            y_out <= (sum_part1 + x_delayed) >> 2;
        end
    end
endmodule