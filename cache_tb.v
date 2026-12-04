module cache_tb;

    reg clk;
    reg rst;

    cache c(
        .clk(clk),
        .rst(rst)
    );

    initial begin
        $dumpfile("C:/Users/B/Documents/verilog/cache/direct-mapped/cache.vcd");
        $dumpvars(0, cache_tb);
    end

    initial begin
        #10;
        $finish;
    end

    initial begin
        clk = 0;
    end

    always #2 clk = !clk;

    // $random, repeat

    initial begin
        repeat (2) begin
            rst = $urandom;
        end
    end

endmodule
