`timescale 1ns/1ps

module mux4_tb;

    reg [7:0] d0, d1, d2, d3;
    reg [1:0] sel;
    wire [7:0] y1, y2;

    mux4 dut1(
        .d0(d0),
        .d1(d1),
        .d2(d2),
        .d3(d3),
        .sel(sel),
        .y(y1)
    );

    mux4_case dut2 (
        .d0(d0),
        .d1(d1),
        .d2(d2),
        .d3(d3),
        .sel(sel),
        .y(y2)
    );

    initial begin

        $dumpfile("sim/mux4.vcd");
        $dumpvars(0, mux4_tb);

        d0 = 8'h12; d1 = 8'h34; d2 = 8'h56; d3 = 8'h78;
        sel = 2'b00;
        #10;

        if (y1 === 8'h12 && y2 === 8'h12)
            $display("PASS: sel = 00");
        else
            $display("FAIL: sel = 00");

        
        sel = 2'b01;
        #10;

        if (y1 === 8'h34 && y2 === 8'h34)
            $display("PASS: sel == 01");
        else    
            $display("FAIL: sel = 01");


        sel = 2'b10;
        #10;

        if (y1 === 8'h56 && y2 === 8'h56)
            $display("PASS: sel == 10");
        else    
            $display("FAIL: sel = 10");


        sel = 2'b11;
        #10;

        if (y1 === 8'h78 && y2 === 8'h78)
            $display("PASS: sel == 11");
        else    
            $display("FAIL: Expected 78, y1 = %h, y2 = %h", y1, y2);

        
        d3 = 8'hFF;
        sel = 2'b11;
        #10;

        if (y1 === 8'hFF && y2 === 8'hFF)
            $display("PASS: sel == 11");
        else    
            $display("FAIL: Expected FF, y1 = %h, y2 = %h", y1, y2);

        d0 = 8'h00;
        sel = 2'b11;
        #10;

        if (y1 === 8'hFF && y2 === 8'hFF)
            $display("PASS: sel == 11");
        else    
            $display("FAIL: Expected FF, y1 = %h, y2 = %h", y1, y2);

        $finish;

    end

endmodule

