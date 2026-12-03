`timescale 1ns / 1ps

module Elevator_FSM_TB;

  logic clk = 0;
  logic rst = 0;
  logic call_up = 0;
  logic call_down = 0;
  logic door_timer_done;
  logic motor_up, motor_down, door_open;

  Elevator_FSM dut (
    .clk(clk),
    .rst(rst),
    .call_up(call_up),
    .call_down(call_down),
    .door_timer_done(door_timer_done),
    .motor_up(motor_up),
    .motor_down(motor_down),
    .door_open(door_open)
  );

  always #5 clk = ~clk;

  logic door_open_q;
  logic [1:0] open_cnt;

  always_ff @(posedge clk) begin
    door_open_q <= door_open;
    if (rst) begin
      door_timer_done <= 1'b0;
      open_cnt <= 0;
    end else begin
      door_timer_done <= 1'b0;
      if (!door_open_q && door_open)
        open_cnt <= 0;
      else if (door_open) begin
        open_cnt <= open_cnt + 1;
        if (open_cnt == 1)
          door_timer_done <= 1'b1;
      end else
        open_cnt <= 0;
    end
  end

  task automatic pulse_call_up();
    begin
      @(posedge clk); call_up <= 1;
      @(posedge clk); call_up <= 0;
    end
  endtask

  task automatic pulse_call_down();
    begin
      @(posedge clk); call_down <= 1;
      @(posedge clk); call_down <= 0;
    end
  endtask

  initial begin
    $dumpfile("Elevator_FSM.vcd");
    $dumpvars(0, Elevator_FSM_TB);

    rst = 1;
    repeat (3) @(posedge clk);
    rst = 0;

    pulse_call_up();
    repeat (10) @(posedge clk);
    pulse_call_down();
    repeat (10) @(posedge clk);

    repeat (5) @(posedge clk);
    $finish;
  end

endmodule
