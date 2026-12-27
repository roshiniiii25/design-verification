`timescale 1ns/1ps

module half_adder_tb;

    reg x;
    reg y;
    wire sum;
    wire carry;

    half_adder dut(
        .x(x),
        .y(y),
        .sum(sum),
        .carry(carry)
    );

    initial begin

    $dumpfile("sim/half_adder.vcd");
    $dumpvars(0, half_adder_tb);

    x = 0; y = 0;
    #10;
    if ((sum === 1'b0) && (carry === 1'b0))
        $display("TEST 1 : PASS");
    else
        $display("TEST 1 : FAIL : x = %b, y = %b, sum = %b, carry = %b", x, y, sum, carry);

    x = 0; y = 1;
    #10;
    if ((sum === 1'b1) && (carry === 1'b0))
        $display("TEST 2 : PASS");
    else
        $display("TEST 2 : FAIL : x = %b, y = %b, sum = %b, carry = %b", x, y, sum, carry);

    x = 1; y = 0;
    #10;
    if ((sum === 1'b1) && (carry === 1'b0))
        $display("TEST 3 : PASS");
    else
        $display("TEST 3 : FAIL : x = %b, y = %b, sum = %b, carry = %b", x, y, sum, carry);

    x = 1; y = 1;
    #10;
    if ((sum === 1'b0) && (carry === 1'b1))
        $display("TEST 4 : PASS");
    else
        $display("TEST 4 : FAIL : x = %b, y = %b, sum = %b, carry = %b", x, y, sum, carry);

    $finish;

    end

endmodule



