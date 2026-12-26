module fsm_101(input clk, rst, in, output reg out);
parameter S0=0, S1=1, S2=2;
reg [1:0] state;
always @(posedge clk) begin
  if(rst) begin state<=S0; out<=0; end
  else begin
    out<=0;
    case(state)
      S0: state <= in ? S1 : S0;
      S1: state <= in ? S1 : S2;
      S2: begin
            if(in) begin state<=S1; out<=1; end
            else state<=S0;
          end
    endcase
  end
end
endmodule
