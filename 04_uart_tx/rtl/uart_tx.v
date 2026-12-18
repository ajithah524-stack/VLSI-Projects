module uart_tx #(parameter CLKS_PER_BIT=16)(input clk,rst_n,start,input[7:0]data_in,output reg tx,busy,done);
localparam IDLE=0,START=1,DATA=2,STOP=3;reg[1:0]state;reg[$clog2(CLKS_PER_BIT+1)-1:0]cnt;reg[2:0]idx;reg[7:0]bufr;
always @(posedge clk or negedge rst_n)if(!rst_n)begin state<=IDLE;tx<=1;busy<=0;done<=0;cnt<=0;idx<=0;bufr<=0;end else begin done<=0;case(state)
IDLE:begin tx<=1;busy<=0;cnt<=0;idx<=0;if(start)begin bufr<=data_in;busy<=1;state<=START;end end
START:begin tx<=0;if(cnt==CLKS_PER_BIT-1)begin cnt<=0;state<=DATA;end else cnt<=cnt+1;end
DATA:begin tx<=bufr[idx];if(cnt==CLKS_PER_BIT-1)begin cnt<=0;if(idx==7)state<=STOP;else idx<=idx+1;end else cnt<=cnt+1;end
STOP:begin tx<=1;if(cnt==CLKS_PER_BIT-1)begin cnt<=0;state<=IDLE;busy<=0;done<=1;end else cnt<=cnt+1;end
endcase end endmodule
