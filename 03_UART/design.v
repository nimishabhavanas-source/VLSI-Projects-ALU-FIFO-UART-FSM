module uart_tx(input clk, rst, start, input [7:0] data,
               output reg tx, busy);
reg [3:0] count; reg [9:0] frame;
always @(posedge clk) begin
  if(rst) begin tx<=1; busy<=0; count<=0; end
  else if(start && !busy) begin
    frame <= {1'b1, data, 1'b0};
    busy<=1; count<=0;
  end else if(busy) begin
    tx <= frame[count];
    count <= count+1;
    if(count==9) begin busy<=0; tx<=1; end
  end
end 
endmodule
