# Day 2 — Learning Notes

## December 27, 2026

### Concepts Learned

- Procedural Verilog
- Automatic sensitivity lists
- Blocking and nonblocking assignments
- Case statements
- Unintended latch inference
- ALU design specifications
- Status flag generation
- Parameterized RTL
- Concatenation and replication operators

### Practical Work Completed

- Implemented an 8-bit 4-to-1 multiplexer using conditional operators.
- Implemented a 4-to-1 multiplexer using procedural Verilog and case statements.
- Implemented an ALU supporting eight operations.
- Added zero, carry, overflow and negative flags.
- Parameterized the ALU operand and result widths.

### Mistakes and Debugging

|                     Mistake                       |                        Lesson Learned                      |
|---------------------------------------------------|------------------------------------------------------------|
|            Incorrect ALU result width             |     Signal widths must match the design specification.     |
|                Missing default case               | Consider unmatched opcode values in four-state simulation. |
|   Assigning values procedurally to wire signals   | Use continuous assignments for wires / declare procedural outputs as reg. |
| Confusing subtraction borrow with signed overflow | Carry and overflow represent different arithmetic interpretations. |

### Verification Insights

- Successful compilation does not prove functional correctness.
- Test cases should target boundary conditions.
- Input sequencing can expose unintended storage behavior.
- Parameterized designs require testing at multiple widths.
- Verification should be based on the design specification rather than assumptions about the RTL.

### Next Steps

Develop a functional verification environment for the parameterized ALU, including directed tests and self-checking mechanisms.