

// 8 to 1 mux from 4 to 1 mux ::

module four_to_mux (
  input logic i0,i1,i2,i3,
  input logic s0,s1,
  input e,
  output logic dout);
  always_comb begin
    case({s1,s0})
       2'b00:dout=i0;
       2'b01:dout=i1;
       2'b10:dout=i2;
       2'b11:dout=i3;
      default dout=2'b00;
      endcase 
    end
endmodule

module eight(
  
  input logic a0,a1,a2,a3,a4,a5,a6,a7,
  input logic sel0,sel1,sel2,
  input e,
  output dout

);
  wire w1,w2,w3;
  assign w1=~e;
  assign e=sel2;
  four_to_mux m0(.i0(a0),.i1(a1),.i2(a2),.i3(a3),.s0(sel0),.s1(sel1),.e(w1),.dout(w2));
  four_to_mux m1(.i0(a4),.i1(a5),.i2(a6),.i3(a7),.s0(sel0),.s1(sel1),.e(e),.dout(w3));
  assign dout=w2|w3;
endmodule 