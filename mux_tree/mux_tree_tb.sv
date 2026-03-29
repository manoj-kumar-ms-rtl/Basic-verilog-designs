module tb;
  logic a0,a1,a2,a3,a4,a5,a6,a7, sel0,sel1,sel2;
  logic e;
  logic dout;
  eight uut (.a0(a0),.a1(a1),.a2(a2),.a3(a3),.a4(a4),.a5(a5),.a6(a6),.a7(a7),.sel0(sel0),.sel2(sel2),.sel1(sel1),.dout(dout));
  
  initial begin
    $monitor("{a7,a6,a5,a4,a3,a2,a1,a0}=%8b|{s2,s1,s0}=%d|dout=%b",{a7,a6,a5,a4,a3,a2,a1,a0},{sel2,sel1,sel0},dout);
    {a7,a6,a5,a4,a3,a2,a1,a0}=8'b0101_0011;
      {sel2,sel1,sel0}=3'b000;
    #5{sel2,sel1,sel0}=3'b001;
    #5{sel2,sel1,sel0}=3'b010;
    #5{sel2,sel1,sel0}=3'b011;
    #5{sel2,sel1,sel0}=3'b100;
    #5{sel2,sel1,sel0}=3'b101;
    #5{sel2,sel1,sel0}=3'b110;
    #5{sel2,sel1,sel0}=3'b111;
    #10$finish;
  end
endmodule 