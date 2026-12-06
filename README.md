# Design, Modification and Performance Analysis of Truncation-Based Error-Tolerant Adder

## Project Overview

This project presents the design, modification, and performance analysis of a 16-bit Truncation-Based Error-Tolerant Adder (ETA).

The work investigates approximate arithmetic techniques that reduce carry propagation delay and hardware complexity by dividing the adder into accurate and inaccurate regions.

The original ETA-I architecture proposed by Ning Zhu et al. is implemented and compared with a modified carry-handling architecture.

## Architectures Implemented

Five architectures are evaluated:

1. Conventional 16-bit Ripple Carry Adder (RCA)
2. Original ETA-I (8:8 partition)
3. Original ETA-I (5:11 partition)
4. Modified ETA (8:8 partition)
5. Modified ETA (5:11 partition)

## Tools and Technologies

- Verilog HDL – RTL design and simulation
- MATLAB – Partition analysis and arithmetic error evaluation
- Cadence Genus – Logic synthesis
- Cadence Innovus – Physical design
- Cadence Virtuoso – Circuit design and implementation
- 90 nm CMOS technology

## Project Methodology

1. Design of a conventional Ripple Carry Adder.
2. Implementation of the original ETA-I architecture.
3. MATLAB-based analysis of different accurate-to-inaccurate bit partitions.
4. Development of a modified carry-handling mechanism.
5. Verilog implementation and functional simulation.
6. Synthesis and physical design evaluation.
7. Comparison of power, area, delay, gate count, and arithmetic accuracy.

## Performance Analysis

The architectures are evaluated using:

- Propagation delay
- Average power consumption
- Silicon area
- Gate count
- Mean Absolute Error (MAE)
- Maximum Absolute Error
- Acceptance Probability
- Exact Match Rate

## Repository Structure

- `Verilog/` – RTL implementations
- `Testbenches/` – Simulation testbenches
- `MATLAB/` – MATLAB analysis programs
- `Results/` – Simulation and hardware performance results
- `Documentation/` – Project report and architecture diagrams

## Project Report

Refer to `Documentation/project_report.pdf` for detailed architecture descriptions, implementation methodology, simulation results, and performance comparisons.

## Layout Implementation

The physical circuit layout of the proposed adder architecture was designed using Cadence Virtuoso in 90 nm CMOS technology.

The layout implementation illustrates the transistor-level realization and physical arrangement of the circuit.

<p align="center">
  <img src="Results/Layout_Virtuoso.png"
       alt="16-bit Error-Tolerant Adder Layout"
       width="850">
</p>

<p align="center">
  <em>Figure: Layout implementation of the Error-Tolerant Adder using Cadence Virtuoso.</em>
</p>

## Contributors

- G. Romith
- P. Hemanth

Department of Electronics and Communication Engineering  
Indian Institute of Information Technology Design and Manufacturing, Kurnool

Academic Year: 2026–2027
