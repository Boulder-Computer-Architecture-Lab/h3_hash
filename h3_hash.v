//////////////////////////////////////////////////////////////////////////////////
//
// Module Name: h3_hash
// Description: H3 hash function
//
// Dependencies: h3_matrix.
//
//////////////////////////////////////////////////////////////////////////////////

module h3_hash #(
    parameter integer ADDR_WIDTH  = 64,
    parameter integer HASH_NUMBER = 0
) (
    input  wire [ADDR_WIDTH-1:0] addr,
    output wire [29:0] hash
);

    wire [63:0] val = addr;
    wire [64*30-1:0] h3_col;

    genvar i;

    generate
        for (i = 0; i < 64; i = i + 1) begin
            localparam [5:0] row = i;
            h3_matrix #(
                .HASH_NUMBER(HASH_NUMBER)) h3 (
                .i(row),
                .data(h3_col[i*30 +: 30])
            );
        end
    endgenerate

    function [29:0] xor_cols;
        input [63:0]      v;
        input [64*30-1:0] cols;
        integer           k;
        begin
            xor_cols = 30'd0;
            for (k = 0; k < 64; k = k + 1)
                if (v[k])
                    xor_cols = xor_cols ^ cols[k*30 +: 30];
        end
    endfunction

    assign hash = xor_cols(val, h3_col);

endmodule // h3_hash
