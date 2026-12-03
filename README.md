# SystemVerilog Digital Design

A collection of synthesizable SystemVerilog modules with testbenches, built in Vivado and targeted at the Digilent Basys 3 (Xilinx Artix-7). It covers combinational logic, comparators, sequential building blocks, and finite state machines.

## Combinational logic (`combinational/`)

| Module | Description | Testbench |
|---|---|---|
| `decoder_2to4` | 2-to-4 one-hot decoder | |
| `priorityencoder` | 4-to-2 priority encoder using `casez` with don't-care bits | `priorityencoder_tb.sv` |
| `case_mux`, `ifelse_mux` | 4-to-1 multiplexer written two ways: `case` statement and if-else chain | `mux_tb.sv` |
| `hex_to_7seg` | Hex digit (0-F) to active-low 7-segment pattern | |
| `hex_to_7seg_top` | Basys 3 top level: four switches drive one display digit | |
| `nbit_eqcomp` | Parameterized N-bit equality comparator built from a `generate` loop of XNORs | `nbit_eqcomp_tb.sv` (exhaustive) |

## Comparators (`comparators/`)

| Module | Description | Testbench |
|---|---|---|
| `comparator_2bit_magnitude` | Behavioral 2-bit magnitude comparator with A > B, A == B, and A < B outputs | `comparator_2bit_magnitude_testbench.sv` (all 16 input pairs) |
| `top_comparator_basys3` | Board demo: switches 0-3 set A and B, LEDs 0-2 show the result (`Basys3_constraints.xdc`) | |
| `comparator_2_bit` (in `comparator_2_1_bit.sv`) | Structural 2-bit comparator composed of two 1-bit comparator cells | `comparator_2_1_bit_testbench.sv` |

## Sequential logic (`sequential/`)

| Module | Description | Testbench |
|---|---|---|
| `nbit_counter` | Parameterized up/down counter with synchronous reset and enable | `nbit_counter_tb.sv` (4- and 8-bit instances) |
| `parameterized_regband` | M x W register file with one synchronous write port and one combinational read port | `parameterized_regband_tb.sv` |

## State machines (`fsm/`)

| Module | Description | Testbench |
|---|---|---|
| `Elevator_FSM` | Moore FSM for a simple elevator controller (IDLE, MOVING_UP, MOVING_DOWN, DOOR_OPEN) | `Elevator_FSM_TB.sv` (models the door timer, dumps a VCD) |
| `Vending_FSMD` | FSM with datapath that accumulates nickels and dimes in a credit register and dispenses at 20 cents | `Vending_FSMD_TB.sv` (dumps a VCD) |

## Running the testbenches

In Vivado, add a module and its testbench as sources, set the testbench as the simulation top, and run behavioral simulation. The testbenches use standard SystemVerilog, so they also work in other SystemVerilog simulators.
