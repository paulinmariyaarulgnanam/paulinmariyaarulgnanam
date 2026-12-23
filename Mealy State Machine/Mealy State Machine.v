module mealy_fsm(x,clk,y);
input x,clk;
output reg y;
reg[1:0]s;
// Initialize the state
initial
begin
s=2'b00;
y=1'b0;
end
always@(posedge clk)
begin
case(s)
2'b00:begin
if(x==1'b0)
begin
y<=1'b0;
s<=2'b00;
end
else if(x==1'b1)
begin
y<=1'b0;
s<=2'b01;
end
end
2'b01:begin
if(x==1'b0)
begin
y<=1'b1;
s<=2'b00;
end
else if(x==1'b1)
begin
y<=1'b0;
s<=2'b11;
end
end
2'b10:begin
if(x==1'b0)
begin
y<=1'b1;
s<=2'b00;
end
else if(x==1'b1)
begin
y<=1'b0;
s<=2'b10;
end
end
2'b11:begin
if(x==1'b0)
begin
y<=1'b1;
s<=2'b00;
end
else if(x==1'b1)
begin
y<=1'b0;
s<=2'b10;
end
end
endcase
end
endmodule
