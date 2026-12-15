`default_nettype none

module alu_4bit(
    input wire [3:0] a,
    input wire [3:0] b,
    input wire [2:0] op,
    output reg [3:0] result,
    output reg carry,
    output wire zero
);

    localparam OP_ADD = 3'b000;
    localparam OP_SUB = 3'b001;
    localparam OP_AND = 3'b010;
    localparam OP_OR = 3'b011;
    localparam OP_XOR = 3'b100;

    wire sub = (op == OP_SUB);
    wire [3:0] b_mod = b ^ {4{sub}};
    wire [3:0] adder_sum;
    wire adder_cout;

    ripple_adder_4 adder(
        .a(a), .b(b_mod), .cin(sub),
        .sum(adder_sum), .cout(adder_cout)
    );

    always @(*) begin
        result = 4'b0000;
        carry = 1'b0;
        case(op)
            OP_ADD: begin
                result = adder_sum;
                carry = adder_cout;
            end

            OP_SUB: begin
                result = adder_sum;
                carry = adder_cout;
            end

            OP_AND: begin
                result = a & b;
            end

            OP_OR: begin
                result = a | b;
            end

            OP_XOR: begin
                result = a ^ b;
            end
        endcase
    end

    assign zero = (result == 4'b0000);

endmodule
