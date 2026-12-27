`timescale 1ns/1ps

module or_gate_tb;

    reg x;
    reg y;
    wire c;

    or_gate dut(

        .x(x),
        .y(y),
        .c(c)
    );

    initial begin

        $dumpfile("sim/or_gate.vcd");
        $dumpvars(0, or_gate_tb);

        x = 0; y = 0;
        #10;
        if (c === 1'b0)
            $display("TEST 1: PASS");
        else
            $display("TEST 1 : FAIL");

        x = 0; y = 1;
        #10;
        if (c === 1'b1)
            $display("TEST 2: PASS");
        else
            $display("TEST 2 : FAIL");

        x = 1; y = 0;
        #10;
        if (c === 1'b1)
            $display("TEST 3: PASS");
        else
            $display("TEST 3 : FAIL");

        x = 1; y = 1;
        #10;
        if (c === 1'b1)
            $display("TEST 4: PASS");
        else
            $display("TEST 4 : FAIL");

        $finish;

    end

endmodule

