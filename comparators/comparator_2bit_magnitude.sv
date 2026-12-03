`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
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
//////////////////////////////////////////////////////////////////////////////////


module comparator_2bit_magnitude(
        input logic [1:0] B, A,
        output logic agtb, aeqb, altb
    );

    assign agtb = (A > B);
    assign aeqb = (A == B);
    assign altb = (A < B);

endmodule
