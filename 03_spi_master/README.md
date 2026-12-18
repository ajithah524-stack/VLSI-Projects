# SPI Master
8-bit SPI Mode 0 master. `DIV` sets half-period in system-clock cycles. Run `iverilog -g2012 -o sim rtl/spi_master.v tb/tb_spi_master.v` then `vvp sim`. Add a MISO scoreboard to fully verify data and timing.
