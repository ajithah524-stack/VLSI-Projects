# Asynchronous FIFO
Dual-clock FIFO using Gray-coded pointers and two-flop pointer synchronizers. Depth must be a power of two. Run with `iverilog -g2012 -o sim rtl/async_fifo.v tb/tb_async_fifo.v` and `vvp sim`. Add CDC constraints/formal checks before hardware use.
