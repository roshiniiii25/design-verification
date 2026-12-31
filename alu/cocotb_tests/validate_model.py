from alu_model import reference_model

test_vectors = [
    # Add your 29 test vectors here

    (5, 3, 0, 8, (8, 0, 0, 0, 0)),
    (255, 1, 0, 8, (0, 1, 1, 0, 0)),
    (127, 1, 0, 8, (128, 0, 0, 1, 1)),
    (128, 128, 0, 8, (0, 1, 1, 1, 0)),
    (0, 0, 0, 8, (0, 1, 0, 0, 0)),
    (8, 3, 1, 8, (5, 0, 0, 0, 0)),
    (3, 5, 1, 8, (254, 0, 1, 0, 1)),
    (128, 1, 1, 8, (127, 0, 0, 1, 0)),
    (127, 255, 1, 8, (128, 0, 1, 1, 1)),
    (128, 128, 1, 8, (0, 1, 0, 0, 0)),
    (85, 170, 2, 8, (0, 1, 0, 0, 0)),
    (255, 240, 2, 8, (240, 0, 0, 0, 1)),
    (85, 170, 3, 8, (255, 0, 0, 0, 1)),
    (255, 255, 3, 8, (255, 0, 0, 0, 1)),
    (170, 170, 4, 8, (0, 1, 0, 0, 0)),
    (240, 15, 4, 8, (255, 0, 0, 0, 1)),
    (0, 0, 5, 8, (255, 0, 0, 0, 1)),
    (255, 170, 5, 8, (0, 1, 0, 0, 0)),
    (1, 0, 6, 8, (2, 0, 0, 0, 0)),
    (128, 255, 6, 8, (0, 1, 0, 0, 0)),
    (255, 0, 7, 8, (127, 0, 0, 0, 0)),
    (1, 170, 7, 8, (0, 1, 0, 0, 0)),
    (128, 128, 7, 8, (64, 0, 0, 0, 0)),
    (15, 1, 0, 4, (0, 1, 1, 0, 0)),
    (7, 1, 0, 4, (8, 0, 0, 1, 1)),
    (0, 1, 1, 4, (15, 0, 1, 0, 1)),
    (65535, 1, 0, 16, (0, 1, 1, 0, 0)),
    (32767, 1, 0, 16, (32768, 0, 0, 1, 1))
]
   
total = 0
passed = 0
failed = 0

for a, b, opcode, width, expected in test_vectors:

    actual = reference_model(a, b, opcode, width)

    # Compare actual and expected
    total += 1
    if actual == expected:
        passed += 1
    else:
        failed += 1
        print(f"FAIL: a={a}, b={b}, opcode={opcode}, width={width}, expected={expected}, actual={actual}")



    # Update counters

    # Print diagnostic information for failures


# Print final summary
print(f"Total tests: {total}")
print(f"Passed: {passed}")
print(f"Failed: {failed}")

if failed > 0:
    raise SystemExit(1)