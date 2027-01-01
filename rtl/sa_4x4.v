module sa_4x4 #(
    parameter integer N      = 4,
    parameter integer DATA_W = 8,
    parameter integer ACC_W  = 32
) (
    input  wire                             clk,
    input  wire                             rst_n,
    input  wire                             clear,
    input  wire                             en,
    input  wire signed [N*DATA_W-1:0]       a_row, // Flattened: a_row[i] = a_row[i*DATA_W +: DATA_W]
    input  wire signed [N*DATA_W-1:0]       b_col, // Flattened: b_col[j] = b_col[j*DATA_W +: DATA_W]
    output wire signed [N*N*ACC_W-1:0]      c      // Flattened: c[i*N+j] = c[(i*N+j)*ACC_W +: ACC_W]
);

    // Oversized 2D wire grids eliminate boundary if/else checks inside the PE loop
    wire signed [DATA_W-1:0] a_wire [0:N-1][0:N];
    wire signed [DATA_W-1:0] b_wire [0:N][0:N-1];

    genvar i, j;
    generate
        // Connect left and top boundary inputs to edge wires
        for (i = 0; i < N; i = i + 1) begin : gen_a_edge
            assign a_wire[i][0] = a_row[i*DATA_W +: DATA_W];
        end

        for (j = 0; j < N; j = j + 1) begin : gen_b_edge
            assign b_wire[0][j] = b_col[j*DATA_W +: DATA_W];
        end

        // Instantiate the N x N grid of PEs
        for (i = 0; i < N; i = i + 1) begin : gen_row
            for (j = 0; j < N; j = j + 1) begin : gen_col
                pe #(
                    .DATA_W (DATA_W),
                    .ACC_W  (ACC_W)
                ) u_pe (
                    .clk   (clk),
                    .rst_n (rst_n),
                    .clear (clear),
                    .en    (en),
                    .a_in  (a_wire[i][j]),
                    .b_in  (b_wire[i][j]),
                    .a_out (a_wire[i][j+1]),
                    .b_out (b_wire[i+1][j]),
                    .acc   (c[(i*N + j)*ACC_W +: ACC_W])
                );
            end
        end
    endgenerate

endmodule
