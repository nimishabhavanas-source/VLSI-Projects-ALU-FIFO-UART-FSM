module tb_fsm;
reg clk=0, rst, in; wire out;
fsm_101 dut(clk,rst,in,out);
always #5 clk=~clk;
initial begin
  rst=1; in=0; #10; rst=0;
  in=1; #10; in=0; #10; in=1; #10; in=0; #10; in=1; #20;
  $finish;
end
endmodule
