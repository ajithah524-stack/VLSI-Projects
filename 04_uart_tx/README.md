# UART Transmitter
Parameterized 8-N-1 UART TX. `CLKS_PER_BIT = clock frequency / baud rate`. Run `iverilog -g2012 -o sim rtl/uart_tx.v tb/tb_uart_tx.v` then `vvp sim`. Add a serial decoder scoreboard for full data/timing verification.
