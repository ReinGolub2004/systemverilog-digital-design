`timescale 1ns / 1ps
////////////////////////////////////////////////////////////////////////
// Company:
// Engineer: Rein Golubjatnikov
//
// Create Date: 09/08/2025 05:00:09 PM
// Design Name:
// Module Name: comparator_2bit_magnitude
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
////////////////////////////////////////////////////////////////////////


module top_comparator_basys3(
    // Switches
    input  sw0, // B bit 0
    input  sw1, // B bit 1
    input  sw2, // A bit 0
    input  sw3, // A bit 1

    // LEDs
    output led0, // A < B
    output led1, // A == B
    output led2  // A > B
);


    wire [1:0] A;
    wire [1:0] B;


    assign A = {sw3, sw2}; // MSB = sw3, LSB = sw2
    assign B = {sw1, sw0}; // MSB = sw1, LSB = sw0


    comparator_2bit_magnitude dut (
        .A(A),
        .B(B),
        .agtb(led2),
        .aeqb(led1),
        .altb(led0)
    );

endmodule
