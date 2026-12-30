# ALU Verification Plan

## 1. Overview

This document describes the functional verification plan for a parameterized Arithmetic Logic Unit (ALU) implemented in Verilog.

The objective is to verify the correctness of all eight ALU operations and four status flags using a reusable, self-checking testbench.

The current verification environment targets the default 8-bit configuration.

## 2. Design Under Test (DUT)

- Module: `alu`
- RTL file: `rtl/alu.v`
- Testbench: `tb/alu_tb.v`
- Default data width: 8 bits
- Opcode width: 3 bits
- Design type: Combinational RTL

### Supported Operations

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

### Status Flags

| Flag | Description |
|---|---|
| Zero (Z) | Asserted when the stored result is zero |
| Carry (C) | Unsigned carry during addition or unsigned borrow during subtraction |
| Overflow (V) | Asserted when the signed arithmetic result exceeds the representable range |
| Negative (N) | Most significant bit of the stored result |

Carry and overflow are cleared during logical and shift operations.

## 3. Verification Objectives

| Requirement ID | Verification objective |
|---|---|
| ALU-01 | Verify addition functionality |
| ALU-02 | Verify subtraction functionality |
| ALU-03 | Verify bitwise AND |
| ALU-04 | Verify bitwise OR |
| ALU-05 | Verify bitwise XOR |
| ALU-06 | Verify bitwise NOT |
| ALU-07 | Verify logical left shift |
| ALU-08 | Verify logical right shift |
| ALU-09 | Verify zero flag generation |
| ALU-10 | Verify unsigned addition carry |
| ALU-11 | Verify unsigned subtraction borrow |
| ALU-12 | Verify signed addition overflow |
| ALU-13 | Verify signed subtraction overflow |
| ALU-14 | Verify negative flag generation |
| ALU-15 | Verify flag clearing between operations |
| ALU-16 | Verify independence from unused operands |
| ALU-17 | Verify functionality at multiple parameter widths |
| ALU-18 | Verify behavior for unknown opcodes |

## 4. Verification Methodology

The current verification approach uses directed, self-checking simulation.

Test vectors are selected based on the design specification rather than duplicating the RTL implementation.

The following testing strategies are used:

- **Normal testing:** Verify ordinary arithmetic and logical operations.
- **Boundary testing:** Exercise values near signed and unsigned numerical limits.
- **Corner-case testing:** Exercise unusual conditions, including simultaneous assertion of multiple status flags.
- **Transition testing:** Verify that status flags update correctly when switching between operations.
- **Mutation testing:** Introduce deliberate RTL faults to evaluate the effectiveness of the testbench.

## 5. Testbench Architecture

The testbench uses a reusable Verilog task named `check_alu` to apply stimulus and automatically compare DUT outputs against independently calculated expected values.

Each task call performs the following steps:

1. Apply operands and opcode to the DUT.
2. Wait 10 ns for the combinational outputs to settle.
3. Increment the total test counter.
4. Compare the result and all four status flags using case equality (`===`).
5. Increment the appropriate pass or fail counter.
6. Display diagnostic information.
7. Continue to the next test vector.

At the end of simulation, the testbench reports the total number of tests executed, passed and failed.

VCD waveform generation is enabled for visual debugging using GTKWave.

## 6. Directed Test Cases

All operands and results are represented in hexadecimal. Flags are listed in ZCVN order.

| Test ID | Operation | A | B | Expected result | ZCVN |
|---|---|---|---|---|---|
| T01 | ADD | 05 | 03 | 08 | 0000 |
| T02 | ADD | FF | 01 | 00 | 1100 |
| T03 | ADD | 7F | 01 | 80 | 0011 |
| T04 | ADD | 80 | 80 | 00 | 1110 |
| T05 | ADD | 00 | 00 | 00 | 1000 |
| T06 | SUB | 08 | 03 | 05 | 0000 |
| T07 | SUB | 03 | 05 | FE | 0101 |
| T08 | SUB | 80 | 01 | 7F | 0010 |
| T09 | SUB | 7F | FF | 80 | 0111 |
| T10 | SUB | 80 | 80 | 00 | 1000 |
| T11 | AND | 55 | AA | 00 | 1000 |
| T12 | AND | FF | F0 | F0 | 0001 |
| T13 | OR | 55 | AA | FF | 0001 |
| T14 | OR | FF | FF | FF | 0001 |
| T15 | XOR | AA | AA | 00 | 1000 |
| T16 | XOR | F0 | 0F | FF | 0001 |
| T17 | NOT | 00 | 00 | FF | 0001 |
| T18 | NOT | FF | AA | 00 | 1000 |
| T19 | LSL | 01 | 00 | 02 | 0000 |
| T20 | LSL | 80 | FF | 00 | 1000 |
| T21 | LSR | FF | 00 | 7F | 0000 |
| T22 | LSR | 01 | AA | 00 | 1000 |
| T23 | ADD | 80 | 80 | 00 | 1110 |
| T24 | XOR | 80 | 80 | 00 | 1000 |

Tests T23 and T24 are executed consecutively to verify that carry and overflow are cleared when transitioning from an arithmetic operation to a logical operation.

## 7. Requirements Traceability

| Requirement | Associated tests | Status |
|---|---|---|
| ALU-01: Addition | T01–T05, T23 | Pass |
| ALU-02: Subtraction | T06–T10 | Pass |
| ALU-03: AND | T11–T12 | Pass |
| ALU-04: OR | T13–T14 | Pass |
| ALU-05: XOR | T15–T16, T24 | Pass |
| ALU-06: NOT | T17–T18 | Pass |
| ALU-07: LSL | T19–T20 | Pass |
| ALU-08: LSR | T21–T22 | Pass |
| ALU-09: Zero flag | T02, T04, T05, T10, T11, T15 | Pass |
| ALU-10: Carry | T01–T05 | Pass |
| ALU-11: Borrow | T06–T10 | Pass |
| ALU-12: Addition overflow | T01–T05 | Pass |
| ALU-13: Subtraction overflow | T06–T10 | Pass |
| ALU-14: Negative flag | T03, T07, T09, T12–T14, T16, T17 | Pass |
| ALU-15: Flag clearing | T23–T24 | Pass |
| ALU-16: Unused operand independence | T17–T22 | Partial |
| ALU-17: Multiple parameter widths | Not implemented | Pending |
| ALU-18: Unknown opcodes | Not implemented | Pending |

## 8. Mutation Testing

Mutation testing was performed to evaluate whether the testbench could detect deliberately introduced RTL faults.

Each mutation was introduced independently into a temporary copy of the original RTL. The existing testbench and expected values remained unchanged.

| Mutation ID | Injected fault | Expected failures | Observed failures | Status |
|---|---|---:|---:|---|
| M01 | AND replaced with OR | 2 | 2 | Detected |
| M02 | Reversed subtraction borrow condition | 4 | 4 | Detected |
| M03 | Disabled signed overflow detection | 5 | 5 | Detected |

### M01: Incorrect AND Operation

The bitwise AND operation was replaced with bitwise OR.

- Failed tests: T11, T12
- Passed tests: 22
- Demonstrates detection of incorrect functional behavior.

### M02: Incorrect Subtraction Borrow

The unsigned borrow condition was reversed from `a < b` to `a > b`.

- Failed tests: T06, T07, T08, T09
- Passed tests: 20
- Demonstrates detection of incorrect status flags even when arithmetic results are correct.

### M03: Missing Overflow Detection

Signed overflow was forced to zero during addition and subtraction.

- Failed tests: T03, T04, T08, T09, T23
- Passed tests: 19
- Demonstrates the effectiveness of signed arithmetic boundary testing.

All three selected mutations were successfully detected.

## 9. Simulation Results

| Metric | Result |
|---|---|
| ALU configuration | 8-bit |
| Directed tests executed | 24 |
| Tests passed | 24 |
| Tests failed | 0 |
| Directed test pass rate | 100% |
| Operations exercised | 8/8 |
| Output comparisons passed | 120/120 |
| Simulation duration | 240 ns |
| Injected mutations detected | 3/3 |
| Mutation detection rate | 100% for selected mutations |

## 10. Simulation Commands

Compile the RTL and testbench:

```bash
iverilog -Wall -s alu_tb -o sim/alu_tb.out rtl/alu.v tb/alu_tb.v
```

Execute the simulation:

```bash
vvp sim/alu_tb.out
```

View the waveform:

```bash
gtkwave sim/alu.vcd
```

## 11. Verification Exit Criteria

The initial directed verification phase is considered successful when:

- All eight ALU operations have been exercised.
- All four status flags have been checked.
- All 24 directed test cases pass.
- The selected operation transition behaves correctly.
- All three deliberately introduced RTL mutations are detected.
- The original RTL passes regression testing after mutation testing.

These criteria apply only to the initial directed verification phase and do not establish complete functional correctness.

## 12. Current Limitations

- Functional verification is limited to the default 8-bit configuration.
- The testbench uses manually calculated expected values.
- Exhaustive and randomized testing have not been performed.
- Unused operand independence has not been fully verified.
- Unknown and high-impedance input behavior has not been tested.
- Functional and code coverage have not been measured.
- SystemVerilog assertions have not been implemented.

## 13. Future Verification Improvements

- Develop an independent behavioral reference model.
- Implement randomized stimulus generation.
- Verify multiple parameter widths.
- Expand boundary and corner-case testing.
- Implement functional coverage.
- Introduce SystemVerilog assertions.
- Automate regression testing.
- Expand mutation testing to evaluate additional fault scenarios.

## 14. Tools Used

- Verilog
- Icarus Verilog
- VVP
- GTKWave
- Visual Studio Code
- Linux / WSL
- Git and GitHub

## 15. Conclusion

The initial directed verification of the 8-bit ALU successfully passed all 24 test cases, exercising all eight supported operations and four status flags.

Mutation testing further demonstrated that the self-checking testbench can detect the selected functional and status flag faults.

The current verification environment provides a foundation for future randomized, coverage-driven and multi-configuration verification.


## Randomized Verification

### Objective

Extend the directed ALU verification environment with automated randomized stimulus generation and independent expected output calculation.

### Verification Methodology

- Implemented an independent behavioral reference model using Verilog functions.
- Used integer arithmetic to calculate unsigned carry, subtraction borrow and signed overflow.
- Validated the reference model against 24 manually calculated directed test vectors.
- Implemented a reusable randomized checking task.
- Compared the ALU result and all four status flags against the reference model.
- Implemented runtime-configurable seeds and test counts using `$value$plusargs`.
- Used case equality to detect output mismatches, including unexpected unknown values for known expected outputs.

### Regression Results

| Seed | Tests | Passed | Failed |
|---|---:|---:|---:|
| 42 | 1,000 | 1,000 | 0 |
| 100 | 1,000 | 1,000 | 0 |
| 2027 | 1,000 | 1,000 | 0 |
| 42 | 10,000 | 10,000 | 0 |
| Total | 13,000 | 13,000 | 0 |

All four regression runs passed reference model validation with 24/24 successful cases.

### Randomized Mutation Testing

A temporary RTL mutation was introduced by replacing the logical right shift with a signed arithmetic right shift.

| Seed | Tests | Passed | Failed | Mutation detected |
|---|---:|---:|---:|---|
| 42 | 1,000 | 939 | 61 | Yes |
| 42 (repeat) | 1,000 | 939 | 61 | Yes |
| 100 | 1,000 | 944 | 56 | Yes |

The mutation was successfully detected using both seeds. Repeating seed 42 reproduced the same failing test numbers, operands and output mismatches.

The theoretical failure rate was approximately 6.25%, assuming uniform and independent stimulus. Observed failure rates were 6.1% and 5.6%.

### Example Failure Analysis

- Opcode: `111` (LSR)
- Operand A: `8'hD3`
- Operand B: `8'hE3`
- Expected result: `8'h69`
- Actual result: `8'hE9`
- Expected packed output: `12'h690`
- Actual packed output: `12'hE91`

The incorrect arithmetic shift propagated the sign bit, causing mismatches in both the result and negative flag.

### Limitations and Future Improvements

- Randomized verification currently targets the 8-bit ALU configuration.
- The regression contains 13,000 test executions, not necessarily 13,000 unique input combinations.
- Functional and code coverage have not yet been measured.
- Random stimulus does not guarantee that every corner case has been exercised.
- Future improvements include functional coverage, constrained random stimulus, multi-width verification and automated regression scripts.