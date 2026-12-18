`timescale 1ns/1ps
module tb_spi_master;reg clk=0,rst=0,start=0,miso=0;reg[7:0]tx=8'hA5;wire[7:0]rx;wire busy,done,sclk,mosi,cs;
spi_master #(.DIV(2)) dut(clk,rst,start,tx,rx,busy,done,sclk,mosi,miso,cs);always #5 clk=~clk;
initial begin #20 rst=1;@(negedge clk)start=1;@(negedge clk)start=0;wait(done);#1;$display("SPI done rx=%h",rx);$finish;end endmodule
