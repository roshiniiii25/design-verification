`timescale 1ns/1ps

module alu_random_tb;

    integer total_tests;
    integer passed_tests;
    integer failed_tests;

    reg [7:0] a;
    reg [7:0] b;
    reg [2:0] opcode;

    wire [7:0] result;
    wire zero;
    wire carry;
    wire overflow;
    wire negative;

    integer seed;
    integer i;

    reg [7:0] random_a;
    reg [7:0] random_b;
    reg [2:0] random_opcode;

    integer num_tests;

    alu #(.WIDTH(8)) dut (
        .a(a),
        .b(b),
        .opcode(opcode),
        .result(result),
        .zero(zero),
        .carry(carry),
        .overflow(overflow),
        .negative(negative)
    );

    // Reference model
    function [11:0] reference_model;

        input [2:0] opcode;
        input [7:0] a;
        input [7:0] b;

        // Expected outputs
        reg [7:0] exp_result;
        reg exp_zero;
        reg exp_carry;
        reg exp_overflow;
        reg exp_negative;

        // Mathematical intermediate variables
        integer unsigned_a;
        integer unsigned_b;
        integer signed_a;
        integer signed_b;
        integer unsigned_calc;
        integer signed_calc;

        begin

            // TODO 1: Convert operands into integers
            unsigned_a = a;
            unsigned_b = b;
            signed_a = $signed(a);
            signed_b = $signed(b);

            // TODO 2: Initialize expected outputs
            exp_result = 0;
            exp_zero = 0;
            exp_carry = 0;
            exp_overflow = 0;
            exp_negative = 0;

            case (opcode)

                3'b000: begin
                    // ADD
                    unsigned_calc = unsigned_a + unsigned_b;
                    signed_calc = signed_a + signed_b;
                    exp_carry = (unsigned_calc > 255);
                    exp_overflow = (signed_calc > 127) || (signed_calc < -128);
                    exp_result = unsigned_calc;
                end

                3'b001: begin
                    // SUB
                    unsigned_calc = unsigned_a - unsigned_b;
                    signed_calc = signed_a - signed_b;
                    exp_carry = (unsigned_calc < 0);
                    exp_overflow = (signed_calc > 127) || (signed_calc < -128);
                    exp_result = unsigned_calc;
                end

                3'b010: begin
                    // AND
                    exp_result = unsigned_a & unsigned_b;
                end

                3'b011: begin
                    // OR
                    exp_result = unsigned_a | unsigned_b;
                end

                3'b100: begin
                    // XOR
                    exp_result = unsigned_a ^ unsigned_b;
                end

                3'b101: begin
                    // NOT
                    exp_result = ~(unsigned_a);
                end

                3'b110: begin
                    // LSL
                    exp_result = unsigned_a * 2;
                end

                3'b111: begin
                    // LSR
                    exp_result = unsigned_a / 2;
                end

                default: begin
                    // Unknown opcode
                    exp_result = 8'hxx;
                    exp_carry = 1'bx;
                    exp_overflow = 1'bx;
                end

            endcase

            // TODO 3: Calculate zero and negative
            exp_zero = (exp_result == 0);
            exp_negative = (exp_result[7] == 1);

            // TODO 4: Return packed expected outputs
            reference_model = {exp_result, exp_zero, exp_carry, exp_overflow, exp_negative};

        end

    endfunction

    task validate_model;
        input [2:0] test_opcode;
        input [7:0] test_a;
        input [7:0] test_b;
        input [11:0] expected;

        reg [11:0] actual;

        begin 
            actual = reference_model(test_opcode, test_a, test_b);
        
            total_tests = total_tests + 1;

            if (actual === expected) begin
                passed_tests = passed_tests + 1;
                $display("PASS: Test %0d | OP=%b | A=%h | B=%h | Result=%h", total_tests, test_opcode, test_a, test_b, actual);
            end
            else begin
                failed_tests = failed_tests + 1;
                $display("Fail: test %0d", total_tests);
                $display("Expected: %h, Actual: %h", expected, actual);
            end
        end
    endtask

    task check_random;

    input [2:0] test_opcode;
    input [7:0] test_a;
    input [7:0] test_b;

    reg [11:0] expected;
    reg [11:0] actual;

    begin

        // TODO 1: Apply DUT inputs
        opcode = test_opcode;
        a = test_a;
        b = test_b;

        // TODO 2: Calculate expected outputs
        expected = reference_model(test_opcode, test_a, test_b);

        // TODO 3: Wait 10 ns
        #10;

        // TODO 4: Pack actual outputs
        actual = {result, zero, carry, overflow, negative};

        // TODO 5: Increment total counter
        total_tests = total_tests + 1;

        // TODO 6: Compare outputs and
        // update pass/fail counters
        if (actual === expected) begin
            passed_tests = passed_tests + 1;
        end
        else begin
            failed_tests = failed_tests + 1;
            $display("FAIL: Test %0d | OP=%b | A=%h | B=%h", total_tests, test_opcode, test_a, test_b);
            $display("Expected: %h | Actual: %h", expected, actual);
        end

        // TODO 7: Report failures
    end

    endtask



    initial begin

        total_tests = 0;
        passed_tests = 0;
        failed_tests = 0;

        $display("REFERENCE MODEL VALIDATION");

        validate_model(3'b000, 8'h05, 8'h03, 12'h080);
        validate_model(3'b000, 8'hFF, 8'h01, 12'h00C);
        validate_model(3'b000, 8'h7F, 8'h01, 12'h803);
        validate_model(3'b000, 8'h80, 8'h80, 12'h00E);
        validate_model(3'b000, 8'h00, 8'h00, 12'h008);
        validate_model(3'b001, 8'h08, 8'h03, 12'h050);
        validate_model(3'b001, 8'h03, 8'h05, 12'hFE5);
        validate_model(3'b001, 8'h80, 8'h01, 12'h7F2);
        validate_model(3'b001, 8'h7F, 8'hFF, 12'h807);
        validate_model(3'b001, 8'h80, 8'h80, 12'h008);
        validate_model(3'b010, 8'h55, 8'hAA, 12'h008);
        validate_model(3'b010, 8'hFF, 8'hF0, 12'hF01);
        validate_model(3'b011, 8'h55, 8'hAA, 12'hFF1);
        validate_model(3'b011, 8'hFF, 8'hFF, 12'hFF1);
        validate_model(3'b100, 8'hAA, 8'hAA, 12'h008);
        validate_model(3'b100, 8'hF0, 8'h0F, 12'hFF1);
        validate_model(3'b101, 8'h00, 8'h00, 12'hFF1);
        validate_model(3'b101, 8'hFF, 8'hAA, 12'h008);
        validate_model(3'b110, 8'h01, 8'h00, 12'h020);
        validate_model(3'b110, 8'h80, 8'hFF, 12'h008);
        validate_model(3'b111, 8'hFF, 8'h00, 12'h7F0);
        validate_model(3'b111, 8'h01, 8'hAA, 12'h008);
        validate_model(3'b000, 8'h80, 8'h80, 12'h00E);
        validate_model(3'b100, 8'h80, 8'h80, 12'h008);

        $display("===============================");
        $display("REFERENCE MODEL VALIDATION");
        $display("Total tests: %0d", total_tests);
        $display("Passed: %0d", passed_tests);
        $display("Failed: %0d", failed_tests);
        $display("===============================");

        if (failed_tests != 0) begin
            $display("Reference model validation failed.");
            $finish;
        end

        total_tests = 0;
        passed_tests = 0;
        failed_tests = 0;

        if (!$value$plusargs("NUM_TESTS=%d", num_tests)) begin
            num_tests = 1000;
        end

        if (!$value$plusargs("SEED=%d", seed)) begin
            seed = 42;
        end

        $display("RANDOMIZED ALU VERIFICATION");
        $display("Initial seed: %0d", seed);

        if (num_tests <= 0) begin
            $display("ERROR: NUM_TESTS must be positive.");
            $finish;
        end
        
        for (i = 0; i < num_tests; i = i + 1) begin

            random_a = $random(seed);
            random_b = $random(seed);
            random_opcode = $random(seed);

            check_random(random_opcode, random_a, random_b);

        end

        $display("===============================");
        $display("RANDOMIZED ALU VERIFICATION");
        $display("Total tests: %0d", total_tests);
        $display("Passed: %0d", passed_tests);
        $display("Failed: %0d", failed_tests);
        $display("===============================");



        $finish;

    end

endmodule