module mod3(a,b,c,d, out);
   input a,b,c,d;
   output out;
   assign out = (a & d) | (~b & c & d) | (b & c & ~d) | (~a & ~b & ~c & ~d);
endmodule
