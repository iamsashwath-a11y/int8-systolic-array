module pe #(
    parameter integer DATA_W = 8,
    parameter integer ACC_W  = 32
) (
    input  wire                     clk,
    input  wire                     rst_n,   // Active-low, synchronous reset
    input  wire                     clear,   // Synchronous accumulator clear
    input  wire                     en,      // Accumulate enable
    input  wire signed [DATA_W-1:0] a_in,
    input  wire signed [DATA_W-1:0] b_in,
    output reg  signed [DATA_W-1:0] a_out,
    output reg  signed [DATA_W-1:0] b_out,
    output reg  signed [ACC_W-1:0]  acc
);

    // Explicitly sized signed product avoids any width/sign pitfalls
    wire signed [2*DATA_W-1:0] prod = a_in * b_in;

    always @(posedge clk) begin
        if (!rst_n) begin
            a_out <= 0;
            b_out <= 0;
            acc   <= 0;
        end else begin
            // Always forward inputs to neighbouring PEs regardless of en/clear
            a_out <= a_in;
            b_out <= b_in;

            if (clear) begin
                acc <= 0;
            end else if (en) begin
                acc <= acc + prod;
            end
        end
    end

endmodule
