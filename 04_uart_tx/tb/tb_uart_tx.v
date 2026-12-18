`timescale 1ns/1ps
module tb_uart_tx;reg clk=0,rst=0,start=0;reg[7:0]data=8'hA6;wire tx,busy,done;uart_tx #(.CLKS_PER_BIT(4))dut(clk,rst,start,data,tx,busy,done);always #5 clk=~clk;
initial begin #20 rst=1;@(negedge clk)start=1;@(negedge clk)start=0;wait(done);#1;if(tx&& !busy)$display("UART FRAME COMPLETE");else $display("CHECK FAILED");$finish;end endmodule
