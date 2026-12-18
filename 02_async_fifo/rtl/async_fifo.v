module async_fifo #(parameter DW=8, AW=2)(input wr_clk,wr_rst_n,wr_en,input [DW-1:0] din,output full,input rd_clk,rd_rst_n,rd_en,output reg [DW-1:0] dout,output empty);
localparam PW=AW+1; localparam DEPTH=(1<<AW);
reg [DW-1:0] mem[0:DEPTH-1]; reg [PW-1:0] wb,wg,rb,rg,rgw1,rgw2,wgr1,wgr2;
wire [PW-1:0] wbn=wb+(wr_en&&!full), rbn=rb+(rd_en&&!empty);
wire [PW-1:0] wgn=(wbn>>1)^wbn, rgn=(rbn>>1)^rbn;
assign empty=(rg==wgr2);
assign full=(wgn=={~rgw2[PW-1:PW-2],rgw2[PW-3:0]});
always @(posedge wr_clk or negedge wr_rst_n) if(!wr_rst_n)begin wb<=0;wg<=0;rgw1<=0;rgw2<=0;end else begin rgw1<=rg;rgw2<=rgw1;if(wr_en&&!full)begin mem[wb[AW-1:0]]<=din;wb<=wbn;wg<=wgn;end end
always @(posedge rd_clk or negedge rd_rst_n) if(!rd_rst_n)begin rb<=0;rg<=0;wgr1<=0;wgr2<=0;dout<=0;end else begin wgr1<=wg;wgr2<=wgr1;if(rd_en&&!empty)begin dout<=mem[rb[AW-1:0]];rb<=rbn;rg<=rgn;end end
endmodule
