module tb_fifo;
reg clk=0, rst, wr_en, rd_en; reg [7:0] din;
wire [7:0] dout; wire full, empty;
fifo dut(clk,rst,wr_en,rd_en,din,dout,full,empty);
always #5 clk=~clk;
initial begin
  rst=1; wr_en=0; rd_en=0; din=0; #10; rst=0;
  wr_en=1; din=8'd11; #10; din=8'd22; #10; din=8'd33; #10;
  wr_en=0; rd_en=1; #40; $finish;
end
endmodule
