`timescale 1ns/1ps

module alu_tb;

    parameter WIDTH = 8;

    reg [WIDTH-1:0] a, b;
    reg [2:0] opcode;

    wire [WIDTH-1:0] result;
    wire zero, carry, overflow, negative;

    integer total_tests;
    integer passed_tests;
    integer failed_tests;

    alu #(.WIDTH(WIDTH)) dut (
        .a(a),
        .b(b),
        .opcode(opcode),
        .result(result),
        .zero(zero),
        .carry(carry),
        .overflow(overflow),
        .negative(negative)
    );

    task check_alu;

        input [2:0] test_opcode;
        input [WIDTH-1:0] test_a;
        input [WIDTH-1:0] test_b;
        input [WIDTH-1:0] exp_result;
        input exp_zero;
        input exp_carry;
        input exp_overflow;
        input exp_negative;

        begin

            // 1. Apply stimulus
            opcode = test_opcode;
            a = test_a;
            b = test_b;

            // 2. Wait for 10 ns
            #10;

            // 3. Increment total_tests
            total_tests = total_tests + 1;

            if ((result === exp_result) &&
                (zero === exp_zero) &&
                (carry === exp_carry) &&
                (overflow === exp_overflow) &&
                (negative === exp_negative)) begin
                passed_tests = passed_tests + 1;
                $display("PASS: Test %0d opcode=%b A=%h B=%h", total_tests, opcode, a, b);
            end
            else begin
                failed_tests = failed_tests + 1;
                $display("FAIL: opcode=%b A=%h B=%h", opcode, a, b);

                $display("Expected result=%h Actual result=%h", exp_result, result);

                $display("Expected ZCVN=%b%b%b%b", exp_zero, exp_carry, exp_overflow, exp_negative);

                $display("Actual   ZCVN=%b%b%b%b", zero, carry, overflow, negative);
            end

            // 4. Compare all five outputs

            // 5. Update pass/fail counters

            // 6. Print diagnostic messages
            

        end

    endtask

    initial begin

        $dumpfile("sim/alu.vcd");
        $dumpvars(0, alu_tb);

        // Initialize counters
        total_tests = 0;
        passed_tests = 0;
        failed_tests = 0;

        // Execute 24 directed test cases

        // addition and subtraction
        check_alu(3'b000, 8'h05, 8'h03, 8'h08, 1'b0, 1'b0, 1'b0, 1'b0);
        check_alu(3'b000, 8'hFF, 8'h01, 8'h00, 1'b1, 1'b1, 1'b0, 1'b0);
        check_alu(3'b000, 8'h7F, 8'h01, 8'h80, 1'b0, 1'b0, 1'b1, 1'b1);
        check_alu(3'b000, 8'h80, 8'h80, 8'h00, 1'b1, 1'b1, 1'b1, 1'b0);
        check_alu(3'b000, 8'h00, 8'h00, 8'h00, 1'b1, 1'b0, 1'b0, 1'b0);
        check_alu(3'b001, 8'h08, 8'h03, 8'h05, 1'b0, 1'b0, 1'b0, 1'b0);
        check_alu(3'b001, 8'h03, 8'h05, 8'hFE, 1'b0, 1'b1, 1'b0, 1'b1);
        check_alu(3'b001, 8'h80, 8'h01, 8'h7F, 1'b0, 1'b0, 1'b1, 1'b0);
        check_alu(3'b001, 8'h7F, 8'hFF, 8'h80, 1'b0, 1'b1, 1'b1, 1'b1);
        check_alu(3'b001, 8'h80, 8'h80, 8'h00, 1'b1, 1'b0, 1'b0, 1'b0);

        // logical and shift operations
        check_alu(3'b010, 8'h55, 8'hAA, 8'h00, 1'b1, 1'b0, 1'b0, 1'b0);
        check_alu(3'b010, 8'hFF, 8'hF0, 8'hF0, 1'b0, 1'b0, 1'b0, 1'b1);
        check_alu(3'b011, 8'h55, 8'hAA, 8'hFF, 1'b0, 1'b0, 1'b0, 1'b1);
        check_alu(3'b011, 8'hFF, 8'hFF, 8'hFF, 1'b0, 1'b0, 1'b0, 1'b1);
        check_alu(3'b100, 8'hAA, 8'hAA, 8'h00, 1'b1, 1'b0, 1'b0, 1'b0);
        check_alu(3'b100, 8'hF0, 8'h0F, 8'hFF, 1'b0, 1'b0, 1'b0, 1'b1);
        check_alu(3'b101, 8'h00, 8'h00, 8'hFF, 1'b0, 1'b0, 1'b0, 1'b1);
        check_alu(3'b101, 8'hFF, 8'hAA, 8'h00, 1'b1, 1'b0, 1'b0, 1'b0);
        check_alu(3'b110, 8'h01, 8'h00, 8'h02, 1'b0, 1'b0, 1'b0, 1'b0);
        check_alu(3'b110, 8'h80, 8'hFF, 8'h00, 1'b1, 1'b0, 1'b0, 1'b0);
        check_alu(3'b111, 8'hFF, 8'h00, 8'h7F, 1'b0, 1'b0, 1'b0, 1'b0);
        check_alu(3'b111, 8'h01, 8'hAA, 8'h00, 1'b1, 1'b0, 1'b0, 1'b0);

        // operation transition total_tests
        check_alu(3'b000, 8'h80, 8'h80, 8'h00, 1'b1, 1'b1, 1'b1, 1'b0);
        check_alu(3'b100, 8'h80, 8'h80, 8'h00, 1'b1, 1'b0, 1'b0, 1'b0);

        // Display simulation summary
        $display("Total tests: %0d", total_tests);
        $display("Passed: %0d", passed_tests);
        $display("Failed: %0d", failed_tests);

        $finish;

    end

endmodule