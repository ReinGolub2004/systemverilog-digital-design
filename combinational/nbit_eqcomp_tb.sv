`timescale 1ns / 1ps



module nbit_eqcomp_tb;

    localparam N = 4;

    logic [N-1:0] a, b;
    logic eq;


    nbit_eqcomp #(.N(N)) dut (
        .a(a),
        .b(b),
        .eq(eq)
    );

    initial begin

        for (int i = 0; i < (1<<N); i++) begin
            for (int j = 0; j < (1<<N); j++) begin
                a = i;
                b = j;
                #5;
                $display("t=%0t | a=%04b b=%04b | eq=%b", $time, a, b, eq);
            end
        end

        $finish;
    end


endmodule
