/*
    The cache will be an eight of the size of memory. The imaginary memory will hold 2^8 memory blocks.
    The port op is for recieving a signal that represents 0 (read), 1 (write)
*/

module cache(
    input clk,
    input rst
);

    reg valid [31:0];
    reg [2:0] tag [31:0];
    reg [7:0] data [31:0];

    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 32; i = i + 1) begin
                valid[i] <= 0;
                tag[i] <= 0;
                data[i] <= 0;
            end
        end
        else begin
        end
    end

endmodule
