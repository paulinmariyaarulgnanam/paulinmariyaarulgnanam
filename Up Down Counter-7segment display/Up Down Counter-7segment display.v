module up_down_counter_led(clk, rst, dir, seg, an);

input clk, rst, dir;
output reg [6:0] seg;
output reg [7:0] an;

reg [26:0] div_count;
reg [3:0] count;

always @(posedge clk or negedge rst)
begin
    if (!rst)
        div_count <= 0;
    else if (div_count == 99999999)
        div_count <= 0;
    else
        div_count <= div_count + 1'b1;
end

always @(posedge clk or negedge rst)
begin
    if (!rst)
        count <= 0;
    else if (div_count == 99999999)
    begin
        if (dir == 1'b1)
        begin
            if (count == 9)
                count <= 0;
            else
                count <= count + 1'b1;
        end
        else
        begin
            if (count == 0)
                count <= 9;
            else
                count <= count - 1'b1;
        end
    end
end

always @(*)
begin
    an = 8'b11111110;

    case(count)
        0: seg = 7'b1000000;
        1: seg = 7'b1111001;
        2: seg = 7'b0100100;
        3: seg = 7'b0110000;
        4: seg = 7'b0011001;
        5: seg = 7'b0010010;
        6: seg = 7'b0000010;
        7: seg = 7'b1111000;
        8: seg = 7'b0000000;
        9: seg = 7'b0010000;
        default: seg = 7'b1000000;
    endcase
end

endmodule
