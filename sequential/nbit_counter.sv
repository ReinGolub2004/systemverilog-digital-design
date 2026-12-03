`timescale 1ns / 1ps



module nbit_counter #(

    parameter N = 4

    )(
    input logic clk,
    input logic rst,
    input logic en,
    input logic dir,
    output logic [N-1:0] Q
    );

    always_ff @(posedge clk) begin
        if(rst)
            Q <= '0;
        else if (en) begin
            if (dir)
                Q <= Q + 1'b1;
            else
                Q <= Q - 1'b1;
       end
    end

endmodule
