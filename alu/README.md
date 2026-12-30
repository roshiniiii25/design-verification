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

## Verification

The ALU was verified using a self-checking Verilog testbench with reusable tasks, automated output comparisons, detailed failure diagnostics, and pass/fail counters.

### Directed Testing

- 24 directed test vectors
- All eight ALU operations tested
- Result, zero, carry/borrow, overflow, and negative flags checked
- Normal, boundary, corner, and operation transition scenarios
- 24/24 tests passed in the default 8-bit configuration

### Mutation Testing

To evaluate the effectiveness of the testbench, three deliberate RTL faults were introduced independently using temporary copies of the design.

| Injected Fault | Passed Tests | Failed Tests | Detected |
|---|---:|---:|---|
| AND replaced with OR | 22 | 2 | Yes |
| Reversed subtraction borrow | 20 | 4 | Yes |
| Disabled signed overflow detection | 19 | 5 | Yes |

All three injected faults were successfully detected.

### Tools

- Icarus Verilog
- VVP
- GTKWave
- Git and GitHub

### Current Limitations

Verification currently consists of directed testing at the default 8-bit width. Future improvements include randomized testing, independent reference models, multi-width verification, and coverage analysis.

## Learning Objectives

Develop practical experience in digital RTL design, parameterized hardware, arithmetic operations, status flag generation and functional verification.

### Randomized Verification Results

The ALU verification environment includes an independent behavioral reference model, automated randomized stimulus generation, self-checking tasks and reproducible multi-seed regression testing.

- 24/24 directed reference model validation tests passed.
- 13,000/13,000 randomized DUT test executions passed across four regression runs using three distinct seeds.
- Successfully detected an intentionally introduced arithmetic right-shift mutation.
- Demonstrated reproducible failure sequences using identical random seeds.
- Supports runtime-configurable seeds and test counts.

#### Running Randomized Verification

```bash
iverilog -Wall -s alu_random_tb -o sim/alu_random_tb.out rtl/alu.v tb/alu_random_tb.v

vvp sim/alu_random_tb.out +SEED=42 +NUM_TESTS=10000
```

See `docs/verification_plan.md` for detailed verification methodology, regression results, mutation testing and current limitations.