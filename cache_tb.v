module cache_tb;

    reg [7:0] adr;
    reg [7:0] din;

    reg ena;
    reg clk;
    reg op;

    wire [7:0] dout;
    wire miss;

    cache c(
        .adr(adr),
        .din(din),
        .ena(ena),
        .clk(clk),
        .op(op),
        .dout(dout),
        .miss(miss)
    );

    initial begin
        $dumpfile("C:/Users/B/Documents/verilog/cache/direct-mapped/cache.vcd");
        $dumpvars(0, cache_tb);
    end

    initial begin
        #20
        $finish;
    end

    initial begin
        clk = 0;
    end

    always #2 clk = !clk;

    initial begin
        adr = 0;
        din = 0;
        ena = 1;
        op = 0;

        #2;

         adr = 0;
        din = 0;
        ena = 1;
        op = 0;
    end

endmodule
