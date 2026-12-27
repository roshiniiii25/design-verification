module half_adder (

    input wire x,
    input wire y,
    output wire sum,
    output wire carry

);

    assign sum = x ^ y;
    assign carry = x & y;

endmodule  