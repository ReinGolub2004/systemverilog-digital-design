`timescale 1ns / 1ps



module parameterized_regband #(

    parameter M = 4,

    parameter W = 8
    )(

    input logic clk,
    input logic rst,
    input logic wr_en,
    input logic [$clog2(M)-1:0] wr_addr,
    input logic [W-1:0] wr_data,
    input logic [$clog2(M)-1:0] rd_addr,
    output logic [W-1:0] rd_data

    );


    logic [W-1:0] regs [M-1:0];


    always_ff @(posedge clk) begin
        if (rst) begin
            for (int i=0; i<M; i++) regs[i] <= '0;
        end else if (wr_en) begin
            regs[wr_addr] <= wr_data;
        end
    end


    assign rd_data = regs[rd_addr];

endmodule
