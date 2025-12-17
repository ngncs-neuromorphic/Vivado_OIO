//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Command: generate_target bd_2d43_wrapper.bd
//Design : bd_2d43_wrapper
//Purpose: IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module bd_2d43_wrapper
   (SLOT_0_UART_rxd,
    SLOT_0_UART_txd,
    clk);
  input SLOT_0_UART_rxd;
  input SLOT_0_UART_txd;
  input clk;

  wire SLOT_0_UART_rxd;
  wire SLOT_0_UART_txd;
  wire clk;

  bd_2d43 bd_2d43_i
       (.SLOT_0_UART_rxd(SLOT_0_UART_rxd),
        .SLOT_0_UART_txd(SLOT_0_UART_txd),
        .clk(clk));
endmodule
