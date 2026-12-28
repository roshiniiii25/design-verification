# ALU Design Specification

## 1. Design Requirements

The ALU shall be a purely combinational circuit with no clock, reset or internal state.

The operand width shall be configurable through the WIDTH parameter, with a default value of 8. WIDTH must be a positive integer.

## 2. Interface

| Signal | Direction | Width |
|--------|-----------|-------|
|    a   |   Input   | WIDTH |
|    b   |   Input   | WIDTH |
| opcode |   Input   |   3   |
| result |   Output  | WIDTH |
|  zero  |   Output  |   1   |
|  carry |   Output  |   1   |
|overflow|   Output  |   1   |
|negative|   Output  |   1   |

## 3. Functional Requirements

| Opcode | Operation |        Result        |
|--------|-----------|----------------------|
|   000  |    ADD    |         A + B        |
|   001  |    SUB    |         A - B        |
|   010  |    AND    |         A & B        |
|   011  |    OR     |         A OR B       |
|   100  |    XOR    |         A XOR B      |
|   101  |    NOT    |         NOT A        |
|   110  |    LSL    | A shifted left by 1  |
|   111  |    LSR    | A shifted right by 1 |

All results shall be restricted to WIDTH bits.

Operand B shall be ignored during NOT, LSL and LSR operations.

Logical shifts shall fill vacant bit positions with zeros.

## 4. Status Flag Requirements

### Zero

Set when all result bits are zero.

### Carry

- ADD: Set when unsigned addition produces a carry-out.
- SUB: Set when unsigned A is less than unsigned B, indicating a borrow.
- All other operations: Cleared.

### Overflow

- ADD: Set when both operands have the same sign and the result has a different sign.
- SUB: Set when the operands have different signs and the result sign differs from operand A.
- All other operations: Cleared.

### Negative

Equal to the most significant bit of the result.

## 5. Default Behavior

For unmatched opcode values in four-state simulation:

- Result = 0
- Carry = 0
- Overflow = 0
- Zero = 1
- Negative = 0

## 6. Verification Requirements

The design shall be tested for:

- All eight operations
- Normal arithmetic operations
- Unsigned carry and borrow conditions
- Signed overflow conditions
- Zero and negative results
- Minimum and maximum operand values
- Transitions between different operations
- Multiple parameter configurations

Initial verification configurations: 8, 16 and 32 bits.