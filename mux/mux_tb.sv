module tb;
  localparam n=8;
  localparam w=1;
  
  logic [n-1:0][w-1:0]din;
  logic [$clog2(n)-1:0]sel;
  logic[w-1:0]dout;
  logic e;
  
  mux #(.n(n),.w(w))(.din(din),.sel(sel),.dout(dout),.e(e));
  
 initial begin 
    $monitor("din=%8b,sel=%3b|dout=%b",din,sel,dout);
   e=1'b0;sel=3'b0;din=8'b0;
  #5 e=1'b1;
   din=8'b1110_0011;
   sel=3'b111;
   #5;
   din=8'b1100_0101;
   sel=010;
   #5sel=001;
  
 end
endmodule 