module spi_master #(parameter DIV=4)(input clk,rst_n,start,input[7:0]tx_data,output reg[7:0]rx_data,output reg busy,done,output reg sclk,mosi,input miso,output reg cs_n);
reg[7:0]sh;reg[2:0]bitn;reg[$clog2(DIV+1)-1:0]cnt;reg phase;
always @(posedge clk or negedge rst_n)if(!rst_n)begin rx_data<=0;sh<=0;busy<=0;done<=0;sclk<=0;mosi<=0;cs_n<=1;bitn<=0;cnt<=0;phase<=0;end else begin done<=0;
if(!busy)begin sclk<=0;if(start)begin busy<=1;cs_n<=0;sh<=tx_data;rx_data<=0;bitn<=7;mosi<=tx_data[7];cnt<=0;phase<=0;end end
else if(cnt==DIV-1)begin cnt<=0;if(!phase)begin sclk<=1;rx_data<={rx_data[6:0],miso};phase<=1;end else begin sclk<=0;phase<=0;if(bitn==0)begin busy<=0;done<=1;cs_n<=1;mosi<=0;end else begin bitn<=bitn-1;sh<={sh[6:0],1'b0};mosi<=sh[6];end end end else cnt<=cnt+1;end endmodule
