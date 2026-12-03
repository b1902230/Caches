/*
    The cache will be an eight of the size of memory. The imaginary memory will hold 2^8 memory blocks.
    The port op is for recieving a signal that represents 0 (read), 1 (write)
*/

module cache(input [7:0] adr, input [7:0] din, input ena, input clk, input op, output reg [7:0] dout, output reg miss);

    reg valids [31:0];
    reg [4:0] tags [31:0];
    reg [7:0] datas [31:0];

    wire tag;
    wire index;

    assign index = adr[7:3];
    assign tag = adr[2:0];

    always @(posedge clk) begin
        if (ena) begin
            case (op)
                1'b0: begin

                end
                1'b1: begin
                    if (valids[index]) begin
                        datas[index] <= din;
                    end
                end
                default;
            endcase
        end
    end

endmodule
