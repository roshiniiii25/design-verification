`timescale 1ns/1ps

module and_gate_tb;

    reg a;
    reg b;
    wire y;

    and_gate dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin

    $dumpfile("sim/and_gate.vcd");
    $dumpvars(0, and_gate_tb);

    a = 0; b = 0;
    #10;
    if (y === 1'b0)
        $display("Test 1: PASS");
    else
        $display("Test 1: FAIL");

    a = 0; b = 1;
    #10;
    if (y === 1'b0)
        $display("Test 2: PASS");
    else
        $display("Test 2: FAIL");

    a = 1; b = 0;
    #10;
    if (y === 1'b0)
        $display("Test 3: PASS");
    else
        $display("Test 3: FAIL");

    a = 1; b = 1;
    #10;
    if (y === 1'b1)
        $display("Test 4: PASS");
    else
        $display("Test 4: FAIL");

    $finish;

end

endmodule