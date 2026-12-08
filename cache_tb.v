module cache_tb;

    reg clk;
    reg rst;

    reg op;

    reg [7:0] cpu_address;

    reg [7:0] cache_datain;
    wire cache_hit;
    wire cache_miss;
    wire [7:0] cache_dataout;

    reg [7:0] mem_datain;
    reg mem_ready;
    wire mem_write;
    wire mem_read;
    wire [7:0] mem_address;
    wire [7:0] mem_dataout;

    cache c(
        .clk(clk),
        .rst(rst),
        .op(op),
        .cpu_address(cpu_address),
        .cache_datain(cache_datain),
        .cache_hit(cache_hit),
        .cache_miss(cache_miss),
        .cache_dataout(cache_dataout),
        .mem_datain(mem_datain),
        .mem_ready(mem_ready),
        .mem_write(mem_write),
        .mem_read(mem_read),
        .mem_address(mem_address),
        .mem_dataout(mem_dataout)
    );

    initial begin
        $dumpfile("cache.vcd");
        $dumpvars(1, cache_tb);
    end

    initial begin
        clk = 0;
    end

    always #1 clk = !clk;

    initial begin
        rst = 1;
        op = 0;
        cpu_address = 8'h00;
        cache_datain = 8'hae;

        #1;

        rst = 0;

        #1;

        op = 1;

        #1;

        $finish;
    end

endmodule
