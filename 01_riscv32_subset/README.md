# RV32I Subset Processor
Single-cycle educational processor supporting ADD, SUB, AND, OR, ADDI, LW, SW and BEQ. Not a complete/compliance-tested RV32I core.

Run: `iverilog -g2012 -o sim rtl/rv32i_subset.v tb/tb_rv32i_subset.v` then `vvp sim`.
