module mux#(parameter int n=8,
           parameter int w=1)
  (
    input logic [n-1:0][w-1:0]din,
    input logic [$clog2(n)-1:0]sel,
    output logic[w-1:0]dout,
    input logic e
  );
  always_comb begin
    if(!e)
      dout='0;
    else begin
      dout=din[sel];
    end
  end
endmodule 