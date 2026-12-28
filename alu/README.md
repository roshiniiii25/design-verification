# Parameterized Arithmetic Logic Unit (ALU)

## Project Overview

A parameterized combinational Arithmetic Logic Unit implemented in Verilog. The design supports eight arithmetic, logical and shift operations, along with four status flags.

## Features

- Configurable operand width (default: 8 bits)
- Eight ALU operations
- Zero, carry, overflow and negative flags
- Signed overflow detection
- Unsigned carry and borrow detection
- Combinational RTL implementation
- Complete procedural assignments to prevent unintended latch inference

## Supported Operations

| Opcode | Operation | Description |
|---|---|---|
| 000 | ADD | Addition |
| 001 | SUB | Subtraction |
| 010 | AND | Bitwise AND |
| 011 | OR | Bitwise OR |
| 100 | XOR | Bitwise XOR |
| 101 | NOT | Bitwise complement of A |
| 110 | LSL | Logical left shift by one bit |
| 111 | LSR | Logical right shift by one bit |

## Tools

- Verilog
- Icarus Verilog
- GTKWave
- VS Code
- Git
- Ubuntu / WSL

## Project Structure

- `rtl/` — RTL implementation
- `tb/` — Testbenches
- `sim/` — Generated simulation files
- `docs/` — Design specification and learning notes

## Compilation

```bash
iverilog -Wall -s alu -o sim/alu8.out rtl/alu.v
```

## Project Status

- [x] Design specification
- [x] Basic ALU implementation
- [x] Status flag implementation
- [x] Parameterization
- [ ] Directed functional verification
- [ ] Self-checking testbench
- [ ] Randomized testing
- [ ] Functional coverage analysis

## Learning Objectives

Develop practical experience in digital RTL design, parameterized hardware, arithmetic operations, status flag generation and functional verification.