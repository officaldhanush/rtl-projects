module tb( );

reg  D;
reg clk;
reg clr;
reg load;
reg en;
wire q;

tb dut(
      .D(D),
      .clk(clk),
      .clr(clr),
      .load(load),
      .en(en),
      .q(q) );


endmodule
