module cntr_tb;

   reg rst, clk;
   wire c1, c0;
   
   cntr uut (.clk(clk), .rst(rst), .c1(c1), .c0(c0));

   initial begin
      clk = 0;
      forever #5 clk = ~clk;
   end

   initial begin
      $dumpfile("cntr.vcd");
      $dumpvars(0, cntr_tb);
      
      rst = 1;
      #10;
      rst = 0;
      #60;
      $finish;
   end
endmodule
