module cache_tb;

    reg clk;
    reg rst;

    reg [7:0] cpu_address;

    wire cache_hit;
    wire cache_miss;
    wire [7:0] cache_dataout;

    reg [7:0] mem_datain;
    reg mem_ready;
    wire mem_write;
    wire mem_read;
    wire [7:0] mem_address;

    cache c(
        .clk(clk),
        .rst(rst),
        .cpu_address(cpu_address),
        .cache_hit(cache_hit),
        .cache_miss(cache_miss),
        .cache_dataout(cache_dataout),
        .mem_datain(mem_datain),
        .mem_ready(mem_ready),
        .mem_write(mem_write),
        .mem_read(mem_read),
        .mem_address(mem_address)
    );

    initial begin
        $dumpfile("cache.vcd");
        $dumpvars(1, cache_tb);
    end

    initial begin
        #20;
        $finish;
    end

    initial begin
        clk = 0;
    end

    always #1 clk = !clk;

    initial begin
        // Reset
        rst = 1;
        mem_ready = 0;
        mem_datain = 8'h00;
        cpu_address = 8'h10;
        #1;

        // Release reset
        rst = 0;
        #1;

        // Access address that is not cached
        cpu_address = 8'h10;
        #1;

        // Expected:
        // cache_hit  = 0
        // cache_miss = 1
        // mem_read   = 1

        // Memory is still not ready
        mem_ready = 0;
        #5;

        // Expected:
        // Cache continues waiting
        // No valid cache data should be returned yet

        // Memory becomes ready
        mem_datain = 8'hAB;
        mem_ready = 1;
        #1;

        // Expected:
        // Memory data is received
        // Cache stores 8'hAB at address 8'h10
        // Cache resolves the miss
    end

endmodule
