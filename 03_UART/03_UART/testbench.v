module tb_uart;
reg clk=0, rst, start; reg [7:0] data; wire tx, busy;
uart_tx dut(clk,rst,start,data,tx,busy);
always #5 clk=~clk;
initial begin
  rst=1; start=0; data=8'h41; #10; rst=0;
  start=1; #10; start=0; #150; $finish;
end
endmodule
