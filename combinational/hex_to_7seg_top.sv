`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////


module hex_to_7seg_top(
    input  logic [3:0] sw,   // switches
    output logic [6:0] seg,  // 7-seg segments
    output logic [3:0] an    // anodes
    );


    assign an = 4'b1110;

    hex_to_7seg decoder (
        .hex(sw),
        .seg(seg)
    );

endmodule
