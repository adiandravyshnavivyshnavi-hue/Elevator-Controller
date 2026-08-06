# Elevator Controller using Verilog

## Overview

This project implements a simple 4-floor Elevator Controller using Verilog HDL. The controller accepts floor requests, determines the direction of travel, moves the elevator accordingly, and stops at the requested floor.

## Features

- 4-floor elevator system
- Floor request handling
- Up and Down movement
- Idle state detection
- Current floor indication
- Fully synthesizable Verilog RTL
- Functional testbench
- Simulation waveform support

## Folder Structure

rtl/
tb/
sim/
docs/

## Inputs

- clk
- rst
- request
- target_floor

## Outputs

- current_floor
- moving_up
- moving_down

## Working

1. Elevator starts at Floor 0.
2. Receives a floor request.
3. Moves up or down one floor per clock cycle.
4. Stops when the destination floor is reached.

## Simulation

Run the design using ModelSim, Vivado Simulator, or Icarus Verilog. View the generated `.vcd` waveform in GTKWave.

## Future Enhancements

- Multiple request queue
- Door open/close control
- Emergency stop
- Overload detection
- Priority scheduling

## Author

Your Name
