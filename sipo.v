module sipo(input clk,rst,in,output reg[3:0]q);
  always @(posedge clk or posedge rst) begin
    if(rst)
      q<=0;
    else
      q<={in,q[3:1]};
  end
endmodule

module sipo(input clk,rst,in,output reg [3:0]q);
  wire q0,q1,q2,q3;
  d_ff(q0,in,clk,rst);
  d_ff(q1,q0,clk,rst);
  d_ff(q2,q1.clk,rst);
  d_ff(q3,q2,clk,rst);
endmodule
module d_ff(input in,clk,rst,output reg q);
  always @(posedge clk or posedge rst)begin
    if(rst)
      q<=0;
    else
      q<=in;
  end
endmodule
    
