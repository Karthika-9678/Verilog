# 8-bit Hierarchical ALU

## Overview

This project implements an **8-bit Arithmetic Logic Unit (ALU)** using Verilog HDL. The design follows a hierarchical architecture, where smaller 4-bit modules are combined to construct an 8-bit ALU.

The ALU performs arithmetic and logical operations based on a 3-bit opcode and generates status flags.

## Features

- Hierarchical RTL design using Verilog HDL.
- 8-bit arithmetic and logic operations.
- Modular implementation using reusable 4-bit components.
- Support for addition and subtraction.
- Support for AND, OR, XOR and NOR operations.
- Zero flag generation.
- Carry-out generation for arithmetic operations.
- Invalid opcode handling.

## Supported Operations

| Opcode | Operation | Description |
|:---:|---|---|
| `000` | ADD | A + B |
| `001` | SUB | A - B |
| `010` | AND | A AND B |
| `011` | OR | A OR B |
| `100` | XOR | A XOR B |
| `101` | NOR | A NOR B |
| `110` | Invalid | Output = 0 |
| `111` | Invalid | Output = 0 |

## Architecture

The design consists of the following modules:

| Module | Description |
|---|---|
| `add4` | 4-bit adder/subtractor |
| `logic4` | 4-bit logical operation unit |
| `mux2x4` | 4-bit 2:1 multiplexer |
| `alu_top` | Top-level 8-bit ALU integrating all submodules |

Two 4-bit arithmetic units are connected to perform 8-bit arithmetic operations. Similarly, the logic units and multiplexers are combined to produce the final 8-bit output.

## Status Flags

- **Carry (`cout`):** Represents the carry-out for addition. During subtraction, a value of 1 indicates no unsigned borrow.
- **Zero (`zero`):** Set to 1 when the ALU output is zero.

For logical operations, `cout` is set to 0.

## Project Structure

```text
01_8bit_Hierarchical_ALU/
│
├── README.md
│
├── rtl/
│   └── alu_top.v
│
├── testbench/
│   └── alu_tb.v
│
├── simulation/
│   └── alu_waveform.png
│
└── reports/
    ├── utilization_report.txt
    └── timing_report.txt
```

## Tools Used

- **HDL:** Verilog
- **Design and Synthesis:** Xilinx Vivado
- **Simulation:** Vivado Simulator

## Verification

The design is verified using a Verilog testbench.

The testbench checks the supported arithmetic and logical operations, along with invalid opcodes and status flag behaviour.

## Learning Outcomes

- Understanding hierarchical RTL design.
- Developing modular and reusable Verilog modules.
- Implementing arithmetic and logic operations.
- Understanding carry propagation in multi-module arithmetic circuits.
- Writing testbenches and analysing simulation waveforms.
- Exploring RTL synthesis using Xilinx Vivado.

## Future Improvements

- Add support for additional ALU operations.
- Develop a more comprehensive self-checking testbench.
- Perform synthesis and timing analysis.
- Explore FPGA implementation.

---

**Project Status:** Completed RTL implementation; verification and synthesis documentation to be updated as testing progresses.
