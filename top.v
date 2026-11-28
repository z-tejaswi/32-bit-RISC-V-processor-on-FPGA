// Tang Nano 4K wrapper around mikeakohn/riscv_fpga.
// Only clock, reset button, one output (LED) and the UART are used.
module top
(
  input  clk27,        // 27 MHz oscillator, pin 45
  input  reset_n,      // user button, active low, pin 15
  output led,          // ioport_0 (write a byte to 0x8020)
  output uart_tx,
  input  uart_rx
);

riscv riscv_0
(
  .raw_clk               (clk27),
  .speaker_p             (),
  .speaker_m             (),
  .ioport_0              (led),
  .ioport_1              (),
  .ioport_2              (),
  .ioport_3              (),
  .button_reset          (reset_n),
  .button_halt           (1'b1),
  .button_program_select (1'b1),
  .button_0              (1'b1),
  .spi_clk               (),
  .spi_mosi              (),
  .spi_miso              (1'b0),
  .uart_tx_0             (uart_tx),
  .uart_rx_0             (uart_rx)
);

endmodule
