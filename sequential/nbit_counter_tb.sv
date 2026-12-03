`timescale 1ns / 1ps

module nbit_counter_tb;
    logic clk;
    logic rst;
    logic en;
    logic dir;
    logic [3:0] Q4;
    logic [7:0] Q8;



    nbit_counter #(4) dut4 (
        .clk(clk), .rst(rst), .en(en), .dir(dir), .Q(Q4)
        );

    nbit_counter #(8) dut8 (
        .clk(clk), .rst(rst), .en(en), .dir(dir), .Q(Q8)
        );

        initial clk = 0;
        always #5 clk = ~clk;

        initial begin

            rst =1;
            en = 1;
            dir = 1;
            #12;


            rst = 0;
            en = 1;
            dir = 1;
            repeat(10) @(posedge clk);


            dir = 0;
            repeat(6) @(posedge clk);

            en = 0;
            repeat(4) @(posedge clk);

            rst = 1;
            @(posedge clk);
            rst = 0;

            en = 1;
            dir = 1;
            repeat(10) @(posedge clk);

            $stop;

         end



endmodule
