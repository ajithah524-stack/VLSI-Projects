`timescale 1ns/1ps
module tb_async_fifo; reg wc=0,rc=0,wrst=0,rrst=0,we=0,re=0;reg[7:0]di=0;wire[7:0]do_;wire f,e;
async_fifo dut(wc,wrst,we,di,f,rc,rrst,re,do_,e);always #5 wc=~wc;always #7 rc=~rc;
integer k;initial begin #20;wrst=1;rrst=1;for(k=0;k<4;k=k+1)begin @(negedge wc);we=1;di=8'hA0+k;end @(negedge wc);we=0;repeat(4)@(posedge rc);for(k=0;k<4;k=k+1)begin @(negedge rc);re=1;@(posedge rc);#1;$display("read %h",do_);end @(negedge rc);re=0;#20;$finish;end endmodule
