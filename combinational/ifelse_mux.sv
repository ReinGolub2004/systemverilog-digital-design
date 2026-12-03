`timescale 1ns / 1ps



module ifelse_mux(

        input logic [3:0] in,
        input logic [1:0] sel,
        output logic y

    );


    always_comb begin

        if (sel == 2'b00)
            y = in[0];
        else if (sel == 2'b01)
            y = in[1];
        else if (sel == 2'b10)
            y = in[2];
        else
            y = in[3];
    end

endmodule
