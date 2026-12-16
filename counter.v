`default_nettype none
module counter(
 input [3:0]D,
 input clk,
 input clr,
 input load,
 input en,
 output reg [3:0]q );

always @(posedge clk) begin

 if (clr==1) begin
    q<=4'b0000;
 end

else if (load==1) begin
    q<=D;
  end

else if (en==1) begin
    q<=q+4'b0001;       
      
  end

end
endmodule
`default_nettype wire
