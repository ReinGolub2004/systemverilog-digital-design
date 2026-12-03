`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer: Rein Golubjatnikov
//
// Create Date: 09/08/2025 03:35:40 PM
// Design Name:
// Module Name: comparator_2_1_bit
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


module comparator_1_bit(

        input logic A, B,
        output logic lt, gt, eq
);

        assign lt = (~A & B);
        assign gt = (A & ~B);
        assign eq = ~(lt | gt);

endmodule

module comparator_2_bit(

        input logic [1:0] A, B,
        output logic lt, gt, eq
);

        logic lt1, eq1, gt1;
        logic lt0, eq0, gt0;


         comparator_1_bit compMSB (.A(A[1]), .B(B[1]), .lt(lt1), .eq(eq1), .gt(gt1));
         comparator_1_bit compLSB (.A(A[0]), .B(B[0]), .lt(lt0), .eq(eq0), .gt(gt0));


        assign lt = lt1 | (eq1 & lt0);
        assign gt = gt1 | (eq1 & gt0);
        assign eq = eq1 & eq0;
endmodule


