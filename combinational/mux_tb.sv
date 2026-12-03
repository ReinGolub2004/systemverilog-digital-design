`timescale 1ns / 1ps

module ifelse_mux_tb;


    logic [3:0] in;
    logic [1:0] sel;
    logic       y;


    case_mux dut (
        .in(in),
        .sel(sel),
        .y(y)
    );

    initial begin

        in = 4'b1010;
        $display("Testing input pattern: %b", in);
        for (int i = 0; i < 4; i++) begin
            sel = i;
            #10;
            $display("t=%0t | sel=%02b | y=%b", $time, sel, y);
        end


        in = 4'b0110;
        $display("Testing input pattern: %b", in);
        for (int i = 0; i < 4; i++) begin
            sel = i;
            #10;
            $display("t=%0t | sel=%02b | y=%b", $time, sel, y);
        end


        in = 4'b1111;
        $display("Testing input pattern: %b", in);
        for (int i = 0; i < 4; i++) begin
            sel = i;
            #10;
            $display("t=%0t | sel=%02b | y=%b", $time, sel, y);
        end

        $stop;
    end

endmodule
