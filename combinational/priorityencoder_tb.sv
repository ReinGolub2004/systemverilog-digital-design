`timescale 1ns / 1ps



module priorityencoder_tb;

    logic [3:0] D;
    logic [1:0] Y;

    priorityencoder dut (
    .Y(Y), .D(D)
    );

    initial begin
         $display("Time |   D    | Y");
        $display("-----------------");

        D = 4'b0000; #10;
        $display("%4t | %b | %b", $time, D, Y);

        D = 4'b0001; #10;
        $display("%4t | %b | %b", $time, D, Y);

        D = 4'b0010; #10;
        $display("%4t | %b | %b", $time, D, Y);

        D = 4'b0100; #10;
        $display("%4t | %b | %b", $time, D, Y);

        D = 4'b1000; #10;
        $display("%4t | %b | %b", $time, D, Y);

        D = 4'b1010; #10;
        $display("%4t | %b | %b", $time, D, Y);

        D = 4'b0111; #10;
        $display("%4t | %b | %b", $time, D, Y);

        $finish;
    end



endmodule
