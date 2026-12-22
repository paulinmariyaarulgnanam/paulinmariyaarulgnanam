module down_count_fpga(
    input clk,
    input rst,
    output reg [3:0] count
);

reg [26:0] divider;

always @(posedge clk or posedge rst)
begin
    if (rst)
    begin
        divider <= 0;
        count <= 4'b1111;
    end
    else
    begin
        if (divider == 49999999)
        begin
            divider <= 0;
            count <= count - 1'b1;
        end
        else
            divider <= divider - 1'b1;
    end
end

endmodule
