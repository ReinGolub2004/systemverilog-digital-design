`timescale 1ns / 1ps

module Vending_FSMD (
  input  logic clk, rst,
  input  logic nickel_in, dime_in,
  output logic dispense,
  output logic [4:0] credit
);

  typedef enum logic [1:0] {
    ACCUM,
    DISPENSE
  } state_t;
  state_t cs, ns;

  logic [4:0] credit_reg, credit_next, add_amt;
  logic ld_credit, clr_credit;

  always_comb begin
    add_amt = 5'd0;
    if (nickel_in) add_amt = add_amt + 5'd5;
    if (dime_in)   add_amt = add_amt + 5'd10;
  end

  assign dispense = (cs == DISPENSE);
  assign credit   = credit_reg;

  always_comb begin
    credit_next = credit_reg;
    if (clr_credit)
      credit_next = 5'd0;
    else if (ld_credit)
      credit_next = credit_reg + add_amt;
  end

  always_ff @(posedge clk or posedge rst) begin
    if (rst)
      cs <= ACCUM;
    else
      cs <= ns;
  end

  always_ff @(posedge clk or posedge rst) begin
    if (rst)
      credit_reg <= 5'd0;
    else
      credit_reg <= credit_next;
  end

  always_comb begin
    ns         = cs;
    ld_credit  = 1'b0;
    clr_credit = 1'b0;
    unique case (cs)
      ACCUM: begin
        if (add_amt != 5'd0) begin
          ld_credit = 1'b1;
          if ((credit_reg + add_amt) >= 5'd20)
            ns = DISPENSE;
        end
      end
      DISPENSE: begin
        clr_credit = 1'b1;
        ns = ACCUM;
      end
    endcase
  end

endmodule
