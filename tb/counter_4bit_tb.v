`default_nettype none

module counter_4bit_tb;
    reg  clk = 0;
    reg  rst, en;
    wire [3:0] count;

    counter_4bit dut (.clk(clk), .rst(rst), .en(en), .count(count));

    always #5 clk = ~clk;

    integer cycle, enabled_cycles;
    integer pass_count, fail_count;

    initial begin
        $dumpfile("counter_4bit.vcd");
        $dumpvars(0, counter_4bit_tb);
        pass_count = 0; fail_count = 0; enabled_cycles = 0;

        // Reset ở cạnh lên đầu tiên
        rst = 1; en = 0;
        @(posedge clk); #1;
        rst = 0;

        for (cycle = 0; cycle < 40; cycle = cycle + 1) begin
            en = (cycle % 4 != 3);     // cứ 4 chu kỳ thì tắt en 1 lần
            @(posedge clk);
            if (en) enabled_cycles = enabled_cycles + 1;
            #1;                        // chờ count cập nhật

            if (count !== (enabled_cycles % 16)) begin
                fail_count = fail_count + 1;
                if (fail_count <= 5)
                    $display("FAIL cycle=%0d en=%b: got %0d, expected %0d",
                             cycle, en, count, enabled_cycles % 16);
            end else begin
                pass_count = pass_count + 1;
            end
        end

        $display("PASS %0d/%0d", pass_count, pass_count + fail_count);
        $finish;
    end
endmodule