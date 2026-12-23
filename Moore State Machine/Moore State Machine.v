module moore_fsm(x, clk, y);

input x, clk;
output reg y;

reg [1:0] s;
reg [26:0] div_count;

initial
begin
    s = 2'b00;
    y = 1'b0;
    div_count = 0;
end

always @(posedge clk)
begin
    if(div_count == 99999999)
    begin
        div_count <= 0;
        case(s)

        2'b00:
        begin
            y <= 1'b0;
            if(x == 1'b0)
                s <= 2'b01;
            else
                s <= 2'b00;
        end

        2'b01:
        begin
            y <= 1'b1;
            if(x == 1'b0)
                s <= 2'b11;
            else
                s <= 2'b10;
        end

        2'b10:
        begin
            y <= 1'b1;
            if(x == 1'b0)
                s <= 2'b11;
            else
                s <= 2'b10;
        end

        2'b11:
        begin
            y <= 1'b1;
            if(x == 1'b0)
                s <= 2'b00;
            else
                s <= 2'b11;
        end

        endcase
    end
    else
    begin
        div_count <= div_count + 1'b1;
    end
end

endmodule
