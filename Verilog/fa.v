`include "ha.v"

module fa(
  input a,b,cin,
  output sum,cout
);
wire s,c1,c2;
ha instance1(.a(a),.b(b),.sum(s),.carry(c1));
ha instance2(.a(s),.b(cin),.sum(sum),.carry(c2));
or or1(cout,c2,c1);

endmodule