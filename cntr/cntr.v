module cntr(c1, c0, rst, clk);
   input clk, rst;
   output reg c1, c0;

   always @(posedge clk) begin
      if (rst) begin
	c1 <= 1'b0;
	c0 <= 1'b0;
      end
      else begin
	 case ({c1, c0})
	   2'b00: {c1, c0} <= 2'b01;
	   2'b01: {c1, c0} <= 2'b10;
	   2'b10: {c1, c0} <= 2'b11;
	   2'b11: {c1, c0} <= 2'b00;
	 endcase
      end
   end
endmodule
