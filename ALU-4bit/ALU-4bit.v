module alu_4bit_beh(a,b,s,y,cout);
input[3:0]a,b;
input[2:0]s;
output reg[3:0]y;
output reg cout;
always@(*)
begin
  cout=0;
    case(s)
      3'b000: y=a+b;
      3'b001: y=a-b;
      3'b010: y=a&b;
      3'b011: y=a|b;
      3'b100: y=a^b;
      3'b101: y=~a;
      3'b110: y=a<<1;
      3'b111: y=a>>1;
       default : y=4'b0000;
     endcase
end
endmodule
