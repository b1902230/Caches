module cache(
    input clk,
    input rst,

    input op, // 0 store. 1 load.

    input [7:0] cpu_address,

    input [7:0] cache_datain,
    output reg cache_hit,
    output reg cache_miss,
    output reg [7:0] cache_dataout,

    input [7:0] mem_datain,
    input mem_ready,
    output reg mem_write,
    output reg mem_read,
    output reg [7:0] mem_address,
    output reg [7:0] mem_dataout
);

    reg cdirty [31:0];
    reg cvalid [31:0];
    reg [2:0] ctag [31:0];
    reg [7:0] cdata [31:0];

    integer i;

    wire [7:3] index;
    wire [2:0] tag;

    assign index = cpu_address[7:3];
    assign tag = cpu_address[2:0];

    always @(posedge rst) begin
        if (rst) begin
            for (i = 0; i < 32; i = i + 1) begin
                cvalid[i] <= 0;
                ctag[i] <= 0;
                cdata[i] <= 0;
            end
        end
    end

    always @(posedge clk) begin
        if (op) begin
            if (!rst) begin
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

                        cdirty[index] <= 0;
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
    end

    always @(posedge clk) begin
        if (!op) begin
            if (!rst) begin
                if (cvalid[index] == 1) begin
                    if (ctag[index] == tag) begin
                        cdirty[index] <= 1;
                        mem_write <= 0;
                        cdata[index] <= cache_datain;
                    end
                    else begin
                        if (cdirty[index] == 1) begin
                            cache_hit <= 0;
                            cache_miss <= 1;
                            mem_write <= 1;
                            mem_dataout = cdata[index];
                            cdata[index] = cache_datain;
                        end
                        else begin
                            cdata[index] <= cache_datain;
                        end
                    end
                end
                else begin
                    cache_hit <= 0;
                    cache_miss <= 1;
                    mem_write <= 1;
                    mem_dataout <= cache_datain;
                end
            end
        end
    end

endmodule
