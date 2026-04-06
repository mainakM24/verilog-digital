`timescale 1ns/1ps

module mod3tb;
   reg a, b, c, d;
   wire	out;

   mod3 uut(.a(a), .b(b), .c(c), .d(d), .out(out));

   initial begin
      $monitor("%b %b %b %b | %b", a, b, c, d, out);
      a = 0; b = 0; c = 0; d = 0; 
      #10 a = 0; b = 0; c = 1; d = 1; 
      #10 a = 1; b = 0; c = 0; d = 0; 
      #10 a = 1; b = 0; c = 0; d = 1; 
      #10 $finish;
   end
endmodule
