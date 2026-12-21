`default_nettype none

module uart_tx_tb;
    reg        clk = 0;
    reg        rst, tx_start;
    reg  [7:0] tx_data;
    wire       tx, busy;

    uart_tx #(.CLKS_PER_BIT(4)) dut (
        .clk(clk), .rst(rst), .tx_start(tx_start), .tx_data(tx_data),
        .tx(tx), .busy(busy)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("uart_tx.vcd");
        $dumpvars(0, uart_tx_tb);
        $monitor("t=%0t state=%0d tx=%b busy=%b", $time, dut.state, tx, busy);

        rst = 1; tx_start = 0; tx_data = 8'h00;
        @(posedge clk); #1 rst = 0;
        @(posedge clk); #1;

        tx_data = 8'h41; tx_start = 1;     // gửi chữ 'A'
        @(posedge clk); #1 tx_start = 0;   // tx_start chỉ bằng 1 trong 1 chu kỳ

        repeat (50) @(posedge clk);
        $finish;
    end
endmodule