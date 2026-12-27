module full_adder(

    input wire x,
    input wire y,
    input wire cin,
    output wire sum,
    output wire cout

);

    assign sum = x ^ y ^ cin;
    assign cout = (x & y) | (y & cin) | (x & cin);

endmodule