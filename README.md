# FPGA Traffic Light Controller 🚦

## Project Overview

The FPGA Traffic Light Controller is a digital system designed using Verilog HDL and implemented using Finite State Machine (FSM) methodology. This project controls traffic flow at a road intersection by generating proper Red, Yellow, and Green light sequences for North-South and East-West directions.

The design is simulated and verified using a testbench to analyze traffic signal transitions and timing behavior.

---

## Project Objective

- To design and implement a traffic light controller using FPGA concepts.
- To develop FSM-based control logic using Verilog HDL.
- To generate proper traffic signal timing sequences.
- To understand digital system design and verification.
- To simulate and analyze the controller output waveform.

---

## Key Features

- FSM-based traffic light controller.
- Controls two-way road intersection.
- Separate traffic signals for:
  - North-South direction
  - East-West direction
- Automatic switching between:
  - Green signal
  - Yellow signal
  - Red signal
- Verilog HDL implementation.
- Testbench verification.
- Simulation waveform generation.
- FPGA compatible design.

---

## Technology Stack

- Verilog HDL
- FPGA Design Concepts
- Finite State Machine (FSM)
- Icarus Verilog
- GTKWave
- Xilinx Vivado

---

## Project Structure

    FPGA-Traffic-Light-Controller/
    │
    ├── traffic_controller.v
    │
    ├── traffic_controller_tb.v
    │
    ├── traffic_controller.vcd
    │
    ├── simulation_output.txt
    │
    └── README.md

---

## Working Principle

The traffic controller operates using a Finite State Machine with different traffic states.

### State 1: North-South Green

- North-South vehicles are allowed to move.
- East-West vehicles remain stopped.

### State 2: North-South Yellow

- Warning signal before switching traffic direction.

### State 3: East-West Green

- East-West vehicles are allowed to move.
- North-South vehicles remain stopped.

### State 4: East-West Yellow

- Warning signal before returning control to North-South direction.

The controller continuously cycles through these states to manage traffic flow.

---

## Simulation Output

Example simulation result:

    Time=0      | NS R=0 Y=0 G=1 | EW R=1 Y=0 G=0

    Time=75000  | NS R=0 Y=1 G=0 | EW R=1 Y=0 G=0

    Time=100000 | NS R=1 Y=0 G=0 | EW R=0 Y=0 G=1

---

## Expected Output

The simulation produces the following traffic signal behavior:

North-South Direction:

    Red    : ON/OFF
    Yellow : ON/OFF
    Green  : ON/OFF


East-West Direction:

    Red    : ON/OFF
    Yellow : ON/OFF
    Green  : ON/OFF


The signals change automatically according to the FSM timing sequence.

---

## Applications

- Smart traffic management systems
- FPGA-based automation projects
- Digital control systems
- Embedded traffic controllers
- Intelligent transportation systems

---

## Future Enhancements

- Add pedestrian crossing control.
- Implement emergency vehicle priority.
- Add traffic density sensors.
- Implement adaptive traffic control.
- Add countdown timer display.
- Deploy on FPGA hardware board.

---

