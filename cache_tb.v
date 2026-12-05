module cache_tb;

    reg clk;
    reg rst;
    reg [7:0] address;

    wire hit;
    wire miss;
    wire [7:0] dataout;

    cache c(
        .clk(clk),
        .rst(rst),
        .address(address),
        .hit(hit),
        .miss(miss),
        .dataout(dataout)
    );

    initial begin
        $dumpfile("");
        $dumpvars(0, cache_tb);
    end

    initial begin
        #10;
        $finish;
    end

    initial begin
        clk = 0;
    end

    always #1 clk = !clk;

    // $random, repeat

    initial begin
      repeat (2) begin
            rst = $urandom_range(0,1);
            address = $random;
            #1;
        end
    end

endmodule
