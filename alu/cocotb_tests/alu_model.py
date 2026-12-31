# alu_model.py

def truncate(value, width):
    return value & ((1 << width) - 1)
    


def to_signed(value, width):
    # Implement signed conversion
    if value & (1 << (width - 1)):
        return value - (1 << width)
    return value


def reference_model(a, b, opcode, width=8):

    # 1. Calculate arithmetic limits
    max_unsigned_value = 2 ** width - 1
    max_signed_value = 2 ** (width - 1) - 1
    min_signed_value = -2 ** (width - 1)

    # 2. Convert operands to signed integers
    signed_a = to_signed(a, width)
    signed_b = to_signed(b, width)

    # 3. Initialize result, carry and overflow
    result = 0
    carry = 0
    overflow = 0

    # 4. Implement all eight operations
    if opcode == 0:  # ADD
        result = a + b
        signed_result = signed_a + signed_b
        carry = int(result > max_unsigned_value)
        overflow = int(signed_result > max_signed_value or signed_result < min_signed_value)
    elif opcode == 1:  # SUB
        result = a - b
        signed_result = signed_a - signed_b
        carry = int(result < 0)
        overflow = int(signed_result > max_signed_value or signed_result < min_signed_value)
    elif opcode == 2:  # AND
        result = a & b
        carry = 0
        overflow = 0
    elif opcode == 3:  # OR
        result = a | b
        carry = 0
        overflow = 0
    elif opcode == 4:  # XOR
        result = a ^ b
        carry = 0
        overflow = 0
    elif opcode == 5:  # NOT
        result = truncate(~a, width)
        carry = 0
        overflow = 0
    elif opcode == 6:  # SHL
        result = a << 1
        carry = 0
        overflow = 0
    elif opcode == 7:  # SHR
        result = a // 2
        carry = 0
        overflow = 0
    else:
        raise ValueError(f"Unknown opcode: {opcode}")


    # 5. Truncate the result
    result = truncate(result, width)

    # 6. Calculate zero and negative flags
    zero = int(result == 0)
    negative = int(result & (1 << (width - 1)) != 0)

    # 7. Return all five outputs
    return result, zero, carry, overflow, negative

if __name__ == "__main__":
    print(reference_model(5, 3, 0))
    print(reference_model(255, 1, 0))
    print(reference_model(127, 1, 0))
    print(reference_model(3, 5, 1))
    print(reference_model(15, 1, 0, width=4))
    print(reference_model(0x80, 0, 6))
    print(reference_model(0x40, 0, 6))
    print(reference_model(0x80, 0, 7))
    print(reference_model(0xFF, 0, 7))