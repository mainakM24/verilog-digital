// `timescale 1ns/1ps
module jkff_tb;
   reg j, k, clk, rst;
   wire	q;

   jkff dut(.j(j), .k(k), .clk(clk), .rst(rst), .q(q));

   initial begin
      clk = 0;
      forever #5 clk = ~clk;
   end 

   initial begin
      $dumpfile("jk.vcd");
      $dumpvars(0, jkff_tb);

      $monitor("%0t | %b, %b | %b", $time, j, k, q);
      $display("Reset = 1");
      rst = 1;
      j = 0;
      k = 0;
      #20;
      $display("Reset = 0");
      // $display("j = 1, k = 0");
      rst = 0;
      #20;
      j = 1; k = 0;
      #20;
      j = 0; k = 0;
      #20;
      j = 1; k = 1;
      #20;
      $finish;
   end
endmodule
