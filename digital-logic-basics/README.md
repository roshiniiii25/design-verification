# Digital Logic Design and Verification

## Project Overview

This project explores fundamental digital logic design and functional verification using Verilog, Icarus Verilog and GTKWave.

## Implemented Designs

- AND gate
- OR gate
- Half adder
- Full adder

## Development Environment

- Windows Subsystem for Linux (WSL)
- Visual Studio Code
- Icarus Verilog
- GTKWave
- Git

## Verification Methodology

Each design was verified using a self-checking Verilog testbench.

The verification process involved:

1. Generating all possible binary input combinations.
2. Determining expected outputs using truth tables.
3. Comparing actual and expected outputs using case equality.
4. Reporting PASS or FAIL for each test case.
5. Generating VCD files and inspecting signal waveforms in GTKWave.

## Verification Results

| Design | Test Cases | Result |
|---|---:|---|
| AND gate | 4 | Waveform verified |
| OR gate | 4 | Passed |
| Half adder | 4 | Waveform verified |
| Full adder | 8 | Waveform verified |

A total of 20 binary input combinations were covered across the four designs.

## Running the Simulation

Example for the full adder:

```bash
mkdir -p sim
iverilog -Wall -s full_adder_tb -o sim/full_adder_tb.out rtl/full_adder.v tb/full_adder_tb.v
vvp sim/full_adder_tb.out
gtkwave sim/full_adder.vcd
```

## Future Work

Build on these fundamentals by implementing and verifying multibit arithmetic circuits and an Arithmetic Logic Unit (ALU).