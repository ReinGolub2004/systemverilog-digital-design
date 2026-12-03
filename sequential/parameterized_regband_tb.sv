`timescale 1ns / 1ps

module parameterized_regband_tb;

    localparam M = 4;
    localparam W = 8;

    logic clk, rst, wr_en;
    logic [$clog2(M)-1:0] wr_addr, rd_addr;
    logic [W-1:0] wr_data, rd_data;

    parameterized_regband #(M, W) dut (
        .clk(clk), .rst(rst), .wr_en(wr_en),
        .wr_addr(wr_addr), .wr_data(wr_data),
        .rd_addr(rd_addr), .rd_data(rd_data)
    );


    initial clk = 0;
    always #5 clk = ~clk;


    initial begin
        rst = 1; wr_en = 0; wr_addr = 0; wr_data = 0; rd_addr = 0;
        #12; rst = 0;


        @(posedge clk);
        wr_en = 1; wr_addr = 0; wr_data = 8'hAA;
        @(posedge clk);
        wr_en = 1; wr_addr = 1; wr_data = 8'hBB;
        @(posedge clk);
        wr_en = 1; wr_addr = 2; wr_data = 8'hCC;
        @(posedge clk);
        wr_en = 0;


        rd_addr = 1; #10;
        rd_addr = 0; #10;
        rd_addr = 2; #10;


        @(posedge clk);
        wr_en = 1; wr_addr = 3; wr_data = 8'hDD;
        rd_addr = 3;
        @(posedge clk);
        wr_en = 0; #10;


        for (int i=0; i<M; i++) begin
            @(posedge clk);
            wr_en = 1; wr_addr = i; wr_data = i*8'h11;
        end
        wr_en = 0;


        for (int i=0; i<M; i++) begin
            rd_addr = i; #10;
        end

        $stop;
    end

endmodule
