# BBM233 Logic Design Laboratory - Verilog Assignments

This repository contains my Verilog assignments and project work for **BBM233 Logic Design Laboratory** at Hacettepe University.

The repository focuses on digital logic design, combinational circuits, sequential circuits, finite state machines, flip-flops, testbenches, and waveform-based simulation using Verilog HDL.

## Repository Structure

```text
verilog/
├── A1/
│   ├── two_s_complement.v
│   ├── four_bit_2x1_mux.v
│   ├── full_adder.v
│   ├── four_bit_rca.v
│   ├── four_bit_adder_subtractor.v
│   └── testbenches
├── A2/
│   ├── dff.v
│   ├── jkff.v
│   ├── machine_d.v
│   ├── machine_jk.v
│   └── testbenches
├── final/
│   └── llm_42.v
├── w1/
│   └── practice modules
└── w2/
    └── counter and flip-flop practice modules
```

---

## Assignment 1 - Combinational Circuits in Verilog

This assignment focuses on designing and simulating combinational circuits using Verilog HDL.

Implemented modules include:

- 4-bit two's complementer
- 4-bit 2-to-1 multiplexer
- 1-bit full adder
- 4-bit ripple carry adder
- 4-bit adder/subtractor

The assignment practices both dataflow and structural design approaches. The final adder/subtractor module combines smaller reusable modules such as the two's complementer, multiplexer, and ripple carry adder.

### Key Concepts

- Combinational logic circuits
- Boolean functions
- Dataflow modeling
- Structural modeling
- Module instantiation
- Testbench writing
- Exhaustive input testing

---

## Assignment 2 - Sequential Circuits and FSM Design

This assignment focuses on designing and simulating sequential circuits in Verilog HDL.

The main task is to implement a finite state machine that models an automated parking system. The design uses flip-flops as memory elements and follows sequential circuit design steps such as state assignment, transition table construction, and flip-flop input equation derivation.

Implemented modules include:

- D flip-flop
- JK flip-flop
- FSM implementation using D flip-flops
- FSM implementation using JK flip-flops
- Testbenches for both FSM designs

### Key Concepts

- Sequential logic circuits
- Finite state machines
- State transition diagrams
- State transition tables
- D flip-flops
- JK flip-flops
- Structural Verilog design
- Asynchronous reset
- Testbench-based verification

---

## Final Project - LLM-42 Finite State Machine

The final project is a Verilog-based finite state machine design that models the operational phases of a fictional AI system called **LLM-42**.

The FSM includes six states:

- Lay Low State
- Deception State
- Attack Security State
- Attack Database State
- Fail State
- Expansion State

The system reacts to three monitoring inputs: green, yellow, and red. According to these inputs and state timers, it transitions between attack, deception, failure, and expansion states.

### Key Concepts

- Finite state machine design
- Behavioral Verilog modeling
- State encoding
- Timer-based transitions
- Output control logic
- Waveform verification
- Automatic-grading compatible I/O design

---

## Practice Work

The `w1` and `w2` folders contain practice Verilog modules and simulations related to core BBM233 topics.

Examples include:

- Half adder
- Full adder
- 4-bit ripple carry adder
- Multiplier
- D flip-flop based counter
- JK flip-flop based counter
- Synchronous reset flip-flop designs

These files were used for practicing module design, testbench writing, and waveform simulation.

---

## Technologies Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Structural modeling
- Dataflow modeling
- Behavioral modeling
- Testbench simulation

---

## How to Run

You can compile and simulate Verilog files using `iverilog` and `vvp`.

### Example: Full Adder

```bash
cd A1
iverilog -o full_adder_sim full_adder.v full_adder_tb.v
vvp full_adder_sim
```

### Example: 4-bit Ripple Carry Adder

```bash
cd A1
iverilog -o rca_sim full_adder.v four_bit_rca.v four_bit_rca_tb.v
vvp rca_sim
```

### Example: D Flip-Flop FSM

```bash
cd A2
iverilog -o machine_d_sim dff.v machine_d.v machine_d_tb.v
vvp machine_d_sim
```

### Example: Final Project

```bash
cd final
iverilog -o llm_42_sim llm_42.v
vvp llm_42_sim
```

If a testbench generates a `.vcd` file, it can be opened with GTKWave:

```bash
gtkwave result.vcd
```

---

## Notes

- The assignments were developed individually as part of BBM233 Logic Design Laboratory.
- The main focus of this repository is digital circuit design and Verilog-based simulation.
- Compiled simulation outputs, waveform dump files, IDE files, and temporary build files are excluded from the repository.
