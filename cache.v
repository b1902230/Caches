/*
    The cache will be an eight of the size of memory. The imaginary memory will hold 2^8 memory blocks.
    The port op is for recieving a signal that represents 0 (read), 1 (write)
*/

module cache(
    input clk,
    input rst,
    input [7:0] address,
    output reg hit,
    output reg miss,
    output reg [7:0] dataout
);

    reg cvalid [31:0];
    reg [2:0] ctag [31:0];
    reg [7:0] cdata [31:0];

    integer i;

    wire [7:3] index;
    wire [2:0] tag;

    assign index = address[7:3];
    assign tag = address[2:0];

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
                    hit <= 1;
                    miss <= 0;
                    dataout <= cdata[index];
                end
            end
        end
    end

endmodule
