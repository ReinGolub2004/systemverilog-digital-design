`timescale 1ns / 1ps

module Elevator_FSM(
    input  logic clk,
    input  logic rst,
    input  logic call_up,
    input  logic call_down,
    input  logic door_timer_done,
    output logic motor_up,
    output logic motor_down,
    output logic door_open
);
  typedef enum logic [1:0] {
    IDLE        = 2'b00,
    MOVING_UP   = 2'b01,
    MOVING_DOWN = 2'b10,
    DOOR_OPEN   = 2'b11
  } state_t;

  state_t cs, ns;

  always_ff @(posedge clk or posedge rst) begin
    if (rst)
      cs <= IDLE;
    else
      cs <= ns;
  end

  always_comb begin
    motor_up   = 1'b0;
    motor_down = 1'b0;
    door_open  = 1'b0;
    ns         = cs;

    unique case (cs)
      IDLE: begin
        if (call_up)
          ns = MOVING_UP;
        else if (call_down)
          ns = MOVING_DOWN;
      end

      MOVING_UP: begin
        motor_up = 1'b1;
        ns = DOOR_OPEN;
      end

      MOVING_DOWN: begin
        motor_down = 1'b1;
        ns = DOOR_OPEN;
      end

      DOOR_OPEN: begin
        door_open = 1'b1;
        if (door_timer_done)
          ns = IDLE;
      end

      default: ns = IDLE;
    endcase
  end
endmodule
