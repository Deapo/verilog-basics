`default_nettype none

module ripple_adder_4_tb;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] sum;
    wire cout;

    ripple_adder_4 dut(.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        a = 4'd5; b = 4'd3; cin = 0; #10;
        $display("%d + %d = %d cout=%b", a, b, sum, cout);

        a = 4'd7; b = 4'd1; cin = 0; #10;
        $display("%d + %d = %d cout=%b", a, b, sum, cout);

        a = 4'd15; b = 4'd1; cin = 0; #10;
        $display("%d + %d = %d cout=%b", a, b, sum, cout);

        $finish;
    end
endmodule