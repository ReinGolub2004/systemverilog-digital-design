`timescale 1ns / 1ps

module Vending_FSMD_TB;

  logic clk, rst;
  logic nickel_in, dime_in;
  logic dispense;
  logic [4:0] credit;

  Vending_FSMD dut (
    .clk(clk),
    .rst(rst),
    .nickel_in(nickel_in),
    .dime_in(dime_in),
    .dispense(dispense),
    .credit(credit)
  );

  initial clk = 1'b0;
  always #5 clk = ~clk;

  task automatic pulse_nickel();
    begin
      @(posedge clk); nickel_in <= 1;
      @(posedge clk); nickel_in <= 0;
    end
  endtask

  task automatic pulse_dime();
    begin
      @(posedge clk); dime_in <= 1;
      @(posedge clk); dime_in <= 0;
    end
  endtask

  task automatic pulse_both();
    begin
      @(posedge clk); nickel_in <= 1; dime_in <= 1;
      @(posedge clk); nickel_in <= 0; dime_in <= 0;
    end
  endtask

  initial begin
    $dumpfile("Vending_FSMD.vcd");
    $dumpvars(0, Vending_FSMD_TB);
    clk = 0;
    rst = 1;
    nickel_in = 0;
    dime_in = 0;
    repeat (3) @(posedge clk);
    rst = 0;

    pulse_nickel();
    repeat (1) @(posedge clk);
    pulse_nickel();
    repeat (1) @(posedge clk);
    pulse_dime();
    repeat (3) @(posedge clk);

    pulse_dime();
    repeat (1) @(posedge clk);
    pulse_dime();
    repeat (3) @(posedge clk);

    pulse_dime();
    repeat (1) @(posedge clk);
    pulse_nickel();
    repeat (1) @(posedge clk);
    pulse_nickel();
    repeat (3) @(posedge clk);

    pulse_both();
    repeat (2) @(posedge clk);
    pulse_both();
    repeat (4) @(posedge clk);

    repeat (6) @(posedge clk);
    $finish;
  end

endmodule

