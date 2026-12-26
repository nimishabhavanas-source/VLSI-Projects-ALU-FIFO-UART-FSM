module tb_alu;
reg [7:0] a, b; reg [2:0] sel; wire [7:0] y;
alu dut(a, b, sel, y);
initial begin
  a=8'd10; b=8'd5;
  sel=0; #10; sel=1; #10; sel=2; #10; sel=3; #10;
  $display("Done y=%d", y); $finish;
end
endmodule
