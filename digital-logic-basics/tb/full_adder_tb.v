`timescale 1ns/1ps

module full_adder_tb;
    reg x;
    reg y;
    reg cin;
    wire sum;
    wire cout;

    full_adder dut(
        .x(x),
        .y(y),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin

    $dumpfile("sim/full_adder.vcd");
    $dumpvars(0, full_adder_tb);

    x = 0; y = 0; cin = 0;
    #10;
    if ((sum === 0) && (cout === 0))
        $display("TEST 1 == PASS");
    else
        $display("TEST 1 : FAIL : x = %b, y = %b, cin = %b, sum = %b, cout = %b", x, y, cin, sum, cout);

    x = 0; y = 0; cin = 1;
    #10;
    if ((sum === 1) && (cout === 0))
        $display("TEST 2 == PASS");
    else
        $display("TEST 2 : FAIL : x = %b, y = %b, cin = %b, sum = %b, cout = %b", x, y, cin, sum, cout);

    x = 0; y = 1; cin = 0;
    #10;
    if ((sum === 1) && (cout === 0))
        $display("TEST 3 == PASS");
    else
        $display("TEST 3 : FAIL : x = %b, y = %b, cin = %b, sum = %b, cout = %b", x, y, cin, sum, cout);

    x = 0; y = 1; cin = 1;
    #10;
    if ((sum === 0) && (cout === 1))
        $display("TEST 4 == PASS");
    else
        $display("TEST 4 : FAIL : x = %b, y = %b, cin = %b, sum = %b, cout = %b", x, y, cin, sum, cout);

    x = 1; y = 0; cin = 0;
    #10;
    if ((sum === 1) && (cout === 0))
        $display("TEST 5 == PASS");
    else
        $display("TEST 5 : FAIL : x = %b, y = %b, cin = %b, sum = %b, cout = %b", x, y, cin, sum, cout);

    x = 1; y = 0; cin = 1;
    #10;
    if ((sum === 0) && (cout === 1))
        $display("TEST 6 == PASS");
    else
        $display("TEST 6 : FAIL : x = %b, y = %b, cin = %b, sum = %b, cout = %b", x, y, cin, sum, cout);

    x = 1; y = 1; cin = 0;
    #10;
    if ((sum === 0) && (cout === 1))
        $display("TEST 7 == PASS");
    else
        $display("TEST 7 : FAIL : x = %b, y = %b, cin = %b, sum = %b, cout = %b", x, y, cin, sum, cout);

    x = 1; y = 1; cin = 1;
    #10;
    if ((sum === 1) && (cout === 1))
        $display("TEST 8 == PASS");
    else
        $display("TEST 8 : FAIL : x = %b, y = %b, cin = %b, sum = %b, cout = %b", x, y, cin, sum, cout);

    $finish;

    end
endmodule










