module fifo(input clk, rst, wr_en, rd_en, input [7:0] din,
            output reg [7:0] dout, output full, empty);
reg [7:0] mem [0:15];
reg [4:0] wr_ptr, rd_ptr;
assign full = (wr_ptr[3:0]==rd_ptr[3:0]) && (wr_ptr[4]!=rd_ptr[4]);
assign empty = (wr_ptr==rd_ptr);
always @(posedge clk) begin
  if(rst) begin wr_ptr<=0; rd_ptr<=0; dout<=0; end
  else begin
    if(wr_en && !full) begin mem[wr_ptr[3:0]]<=din; wr_ptr<=wr_ptr+1; end
    if(rd_en && !empty) begin dout<=mem[rd_ptr[3:0]]; rd_ptr<=rd_ptr+1; end
  end
end
endmodule
