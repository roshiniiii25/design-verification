`timescale 1ns/1ps

module alu #(
    parameter WIDTH = 8
)(
    input wire [WIDTH-1:0] a,
    input wire [WIDTH-1:0] b,
    input wire [2:0] opcode,
    output reg [WIDTH-1:0] result,
    output wire zero,
    output reg carry,
    output reg overflow,
    output wire negative
);

    always @(*) begin
        carry = 1'b0;
        overflow = 1'b0;
        case(opcode)
            3'b000 : begin
                {carry, result} = a + b;
                overflow = (a[WIDTH-1] == b[WIDTH-1]) &&
                           (result[WIDTH-1] != a[WIDTH-1]);
            end

            3'b001 : begin
                result = a - b;
                carry = (a < b);
                overflow = (a[WIDTH-1] != b[WIDTH-1]) &&
                           (result[WIDTH-1] != a[WIDTH-1]);
            end

            3'b010 : result = a & b;
            3'b011 : result = a | b;
            3'b100 : result = a ^ b;
            3'b101 : result = ~a;
            3'b110 : result = a << 1;
            3'b111 : result = a >> 1;
            default : result = {WIDTH{1'b0}};
        endcase
    end

    assign zero = (result == {WIDTH{1'b0}});
    assign negative = result[WIDTH-1];
endmodule 
