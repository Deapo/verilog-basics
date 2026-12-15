`default_nettype none

module alu_4bit_tp;
    reg [3:0] a, b;
    reg [2:0] op;
    wire [3:0] result;
    wire carry, zero;

    alu_4bit dut (
        .a(a), .b(b), .op(op),
        .result(result), .carry(carry), .zero(zero)
    );

    initial begin
        $monitor("op=%b a=%0d b=%0d -> result=%b (%0d) carry=%b zero=%b",
                    op, a, b, result, result, carry, zero);
        a = 4'd6; b = 4'd3;
        op = 3'b000; #10;   // ADD
        op = 3'b001; #10;   // SUB
        op = 3'b010; #10;   // AND
        op = 3'b011; #10;   // OR
        op = 3'b100; #10;   // XOR
        a = 4'd3; b = 4'd3;
        op = 3'b001; #10;
        $finish;
    end
endmodule