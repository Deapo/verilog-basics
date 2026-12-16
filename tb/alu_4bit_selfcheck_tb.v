`default_nettype none

module alu_4bit_selfcheck_tb;
    reg  [3:0] a, b;
    reg  [2:0] op;
    wire [3:0] result;
    wire       carry, zero;

    alu_4bit dut (.a(a), .b(b), .op(op),
                  .result(result), .carry(carry), .zero(zero));

    integer i, j, k;
    integer pass_count, fail_count;

    reg [3:0] exp_result;
    reg       exp_carry;
    reg       exp_zero;

    initial begin
        pass_count = 0;
        fail_count = 0;

        for (k = 0; k < 5; k = k + 1) begin
            for (i = 0; i < 16; i = i + 1) begin
                for (j = 0; j < 16; j = j + 1) begin
                    op = k; a = i; b = j;
                    #1;

                    //Reference model
                    exp_carry = 1'b0;
                    case (op)
                        3'b000: {exp_carry, exp_result} = a + b;
                        3'b001: begin
                            exp_result = a - b;
                            exp_carry  = (a >= b);
                        end
                        3'b010: begin
                            exp_result = a & b;
                        end
                        3'b011: begin
                            exp_result = a | b;
                        end
                        3'b100: begin
                            exp_result = a ^ b;
                        end
                        default: exp_result = 4'b0000;
                    endcase
                    exp_zero = (exp_result == 4'b0000);

                    // So sánh với đầu ra của mạch
                    if (result !== exp_result || carry !== exp_carry || zero !== exp_zero) begin
                        fail_count = fail_count + 1;
                        if (fail_count <= 5)
                            $display("FAIL op=%b a=%0d b=%0d: got %b c=%b z=%b, expected %b c=%b z=%b",
                                     op, a, b, result, carry, zero,
                                     exp_result, exp_carry, exp_zero);
                    end else begin
                        pass_count = pass_count + 1;
                    end
                end
            end
        end

        $display("PASS %0d/%0d", pass_count, pass_count + fail_count);
        $finish;
    end
endmodule