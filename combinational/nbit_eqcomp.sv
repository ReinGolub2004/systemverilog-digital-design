`timescale 1ns / 1ps


module nbit_eqcomp#(
    parameter N = 4
)(
    input logic [N-1:0] a,
    input logic [N-1:0] b,
    output logic eq
    );

    logic [N-1:0] bit_eq;


    genvar i;
    generate
        for (i = 0; i < N; i++) begin : cmp_bits
            assign bit_eq[i] = ~(a[i] ^ b[i]);
        end
    endgenerate


    assign eq = &bit_eq;

endmodule
