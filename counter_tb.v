module tb( );

reg  D;
reg clk;
reg clr;
reg load;
reg en;
wire q;
wire expected_q;
integer error=0;


tb dut(
      .D(D),
      .clk(clk),
      .clr(clr),
      .load(load),
      .en(en),
      .q(q) );



always @(posedge clk) begin

 if (clr==1) begin
   expected_q<=4'b0000;
 end

  else if (load==1) begin
   expected_q<=D;
  end

  else if (en==1) begin
   expected_q<=q+4'b0001;

  end
end





if (expected_q!=) begin
    error++;
end

else if (expected_q==q && error==0) begin
    print("TEST PASSED");
end
else begin
 print("TEST FAILED");
end


initial begin
$monitor("D=%b , clk=%b , load=%b , en=%b , q=%b",D ,clk ,load ,en ,q);

D=0;
clk=0;
load=0;
en=0;
#10


D=0;
clk=1;
load=0;
en=0;
#10

D=0;
clk=0;
load=1;
en=0;
#10

D=0;
clk=0;
load=0;
en=1;
#10

D=1;
clk=1;
load=0;
en=0;
#10

D=0;
clk=0;
load=1;
en=1;
#10

D=1;
clk=0;
load=0;
en=1;
#10

D=0;
clk=1;
load=1;
en=0;
#10

D=1;
clk=0;
load=1;
en=0;
#10

D=0;
clk=1;
load=0;
en=1;
#10

D=1;
clk=1;
load=l;
en=0;
#10

D=0;
clk=1;
load=1;
en=1;
#10

D=1;
clk=1;
load=1;
en=1;
#10

end
endmodule
