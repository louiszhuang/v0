`ifndef SYNTHESIS
`timescale 1ns/1ps

module tb_counter;
    logic        clk = 1'b0;
    logic        rst_n;
    logic [32:0] count;

    // 1ns 半周期（500MHz 仿真时钟），便于快速看到计数推进
    always #1 clk = ~clk;

    counter dut (
        .clk   (clk),
        .rst_n (rst_n),
        .count (count)
    );

    initial begin
        rst_n = 1'b0;
        #10;
        rst_n = 1'b1;
        $display("[%0t] Reset released, start counting to 5853426756...", $time);
    end

    // 每 100,000,000 个周期打印一次，验证是否在正常递增
    always @(posedge clk) begin
        if (rst_n && (count != 0) && ((count % 33'd100_000_000) == 33'd0)) begin
            $display("[%0t] Progress: count = %0d", $time, count);
        end
    end
endmodule
`endif