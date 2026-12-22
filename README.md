# Mealy and Moore Coffee Vending Machine (SystemVerilog / FPGA)

Digital project designed and verified in SystemVerilog that implements the control logic of a coffee vending machine (handling inserted coins, dispensing the product, and returning change) using two classic finite state machine architectures: Mealy and Moore.

## Module Hierarchy

- automatcafea_mealy.sv — Implementation of the Mealy finite state machine, where outputs depend on both the current state and the current inputs.
- automatcafea_moore.sv — Implementation of the Moore finite state machine, where outputs depend exclusively on the current state.
- testbench.sv — Simulation module that simultaneously tests both state machines on the same coin insertion sequences.

## Technologies Used

- HDL Language: SystemVerilog (RTL Design and Verification)
- Development and Simulation Environment: Xilinx Vivado (XSim)

