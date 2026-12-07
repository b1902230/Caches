/*
    The cache will be an eight of the size of memory. The imaginary memory will hold 2^8 memory blocks.
    The port op is for recieving a signal that represents 0 (read), 1 (write)
*/

module cache(
    input clk,
    input rst,

    input [7:0] cpu_address,

    output reg cache_hit,
    output reg cache_miss,
    output reg [7:0] cache_dataout,

    input [7:0] mem_datain,
    input mem_ready,
    output reg mem_write,
    output reg mem_read,
    output reg [7:0] mem_address
);

    reg cvalid [31:0];
    reg [2:0] ctag [31:0];
    reg [7:0] cdata [31:0];

    integer i;

    wire [7:3] index;
    wire [2:0] tag;

    assign index = cpu_address[7:3];
    assign tag = cpu_address[2:0];

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 32; i = i + 1) begin
                cvalid[i] <= 0;
                ctag[i] <= 0;
                cdata[i] <= 0;
            end
        end
        else begin
            if (cvalid[index] == 1) begin
                if (ctag[index] == tag) begin
                    cache_hit <= 1;
                    cache_miss <= 0;
                    cache_dataout <= cdata[index];
                end
            end
            else begin
                if (mem_ready) begin
                    mem_read <= 0;
                    mem_address <= {8{1'bx}};

                    cache_hit <= 0;
                    cache_miss <= 0;

                    cvalid[index] <= 1;
                    ctag[index] <= tag;
                    cdata[index] <= mem_datain;
                end
                else begin
                    mem_read <= 1;
                    mem_address <= cpu_address;

                    cache_hit <= 0;
                    cache_miss <= 1;
                end
            end
        end
    end

endmodule
