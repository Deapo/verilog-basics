`default_nettype none

module dff_tb;
    reg clk = 0;
    reg rst, d;
    wire q;

    dff dut(.clk(clk), .rst(rst), .d(d), .q(q));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("dff.vcd");
        $dumpvars(0, dff_tb);
        $monitor("t=%0t clk=%b rst=%b d=%b q=%b", $time, clk, rst, d, q);

        rst = 1; d = 0; #12;   // t=12
        rst = 0; d = 1; #5;    // t=17
        d = 0;          #2;    // t=19: d xuống 0 trong một thời gian rất ngắn
        d = 1;          #8;    // t=27
        d = 0;          #13;   // t=40
        $finish;
    end
endmodule