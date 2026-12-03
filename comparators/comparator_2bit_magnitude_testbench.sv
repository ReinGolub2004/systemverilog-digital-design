`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 09/08/2025 05:05:40 PM
// Design Name:
// Module Name: comparator_2bit_magnitude_testbench
// Project Name:
// Target Devices:
// Tool Versions:
// Description:
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////


module comparator_2bit_magnitude_testbench;
        logic [1:0] A, B;
        logic agtb, aeqb, altb;


       comparator_2bit_magnitude dut (
                .A(A), .B(B),
                .agtb(agtb), .aeqb(aeqb), .altb(altb)
        );


    initial begin
        $display("Time |  A  B | agtb aeqb altb");
        $display("-----------------------------");
        $monitor("%4t | %02b %02b |   %0b    %0b    %0b",
                 $time, A, B, agtb, aeqb, altb);


     A = 2'b00; B = 2'b00; #10;
        A = 2'b00; B = 2'b01; #10;
        A = 2'b00; B = 2'b10; #10;
        A = 2'b00; B = 2'b11; #10;

        A = 2'b01; B = 2'b00; #10;
        A = 2'b01; B = 2'b01; #10;
        A = 2'b01; B = 2'b10; #10;
        A = 2'b01; B = 2'b11; #10;

        A = 2'b10; B = 2'b00; #10;
        A = 2'b10; B = 2'b01; #10;
        A = 2'b10; B = 2'b10; #10;
        A = 2'b10; B = 2'b11; #10;

        A = 2'b11; B = 2'b00; #10;
        A = 2'b11; B = 2'b01; #10;
        A = 2'b11; B = 2'b10; #10;
        A = 2'b11; B = 2'b11; #10;

        $stop;
    end


endmodule
