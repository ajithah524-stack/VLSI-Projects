`timescale 1ns/1ps
module tb_rv32i_subset;
reg clk=0,reset=1; rv32i_subset dut(clk,reset); always #5 clk=~clk;
initial begin
dut.imem[0]=32'h00700093; dut.imem[1]=32'h00500113;
dut.imem[2]=32'h002081b3; dut.imem[3]=32'h40208233;
#12 reset=0; repeat(5)@(posedge clk); #1;
$display("x1=%0d x2=%0d x3=%0d x4=%0d",dut.regs[1],dut.regs[2],dut.regs[3],dut.regs[4]);
if(dut.regs[3]==12 && dut.regs[4]==2)$display("PASS");else $display("CHECK FAILED");
$finish; end endmodule
