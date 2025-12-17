//Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
//Date        : Tue Dec  2 18:55:13 2025
//Host        : coe-ece-capitolpeak running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target microblaze_bd_wrapper.bd
//Design      : microblaze_bd_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module microblaze_bd_wrapper
   (axi_iic_reset,
    cpu_wr_pulse_o_0,
    iic_main_scl_io,
    iic_main_sda_io,
    mb_clk,
    mb_reset,
    reg0_o_0,
    reg10_o_0,
    reg11_o_0,
    reg1_o_0,
    reg2_o_0,
    reg3_o_0,
    reg4_o_0,
    reg5_o_0,
    reg6_o_0,
    reg7_o_0,
    reg8_o_0,
    reg9_o_0,
    reg_file_clk,
    reg_file_reset,
    ro_in0_0,
    ro_in10_0,
    ro_in11_0,
    ro_in12_0,
    ro_in13_0,
    ro_in14_0,
    ro_in15_0,
    ro_in16_0,
    ro_in17_0,
    ro_in18_0,
    ro_in19_0,
    ro_in1_0,
    ro_in2_0,
    ro_in3_0,
    ro_in4_0,
    ro_in5_0,
    ro_in6_0,
    ro_in7_0,
    ro_in8_0,
    ro_in9_0,
    ro_we_i_0,
    rs232_uart_rxd,
    rs232_uart_txd);
  output [0:0]axi_iic_reset;
  output [11:0]cpu_wr_pulse_o_0;
  inout iic_main_scl_io;
  inout iic_main_sda_io;
  input mb_clk;
  input mb_reset;
  output [31:0]reg0_o_0;
  output [31:0]reg10_o_0;
  output [31:0]reg11_o_0;
  output [31:0]reg1_o_0;
  output [31:0]reg2_o_0;
  output [31:0]reg3_o_0;
  output [31:0]reg4_o_0;
  output [31:0]reg5_o_0;
  output [31:0]reg6_o_0;
  output [31:0]reg7_o_0;
  output [31:0]reg8_o_0;
  output [31:0]reg9_o_0;
  input reg_file_clk;
  input reg_file_reset;
  input [31:0]ro_in0_0;
  input [31:0]ro_in10_0;
  input [31:0]ro_in11_0;
  input [31:0]ro_in12_0;
  input [31:0]ro_in13_0;
  input [31:0]ro_in14_0;
  input [31:0]ro_in15_0;
  input [31:0]ro_in16_0;
  input [31:0]ro_in17_0;
  input [31:0]ro_in18_0;
  input [31:0]ro_in19_0;
  input [31:0]ro_in1_0;
  input [31:0]ro_in2_0;
  input [31:0]ro_in3_0;
  input [31:0]ro_in4_0;
  input [31:0]ro_in5_0;
  input [31:0]ro_in6_0;
  input [31:0]ro_in7_0;
  input [31:0]ro_in8_0;
  input [31:0]ro_in9_0;
  input [19:0]ro_we_i_0;
  input rs232_uart_rxd;
  output rs232_uart_txd;

  wire [0:0]axi_iic_reset;
  wire [11:0]cpu_wr_pulse_o_0;
  wire iic_main_scl_i;
  wire iic_main_scl_io;
  wire iic_main_scl_o;
  wire iic_main_scl_t;
  wire iic_main_sda_i;
  wire iic_main_sda_io;
  wire iic_main_sda_o;
  wire iic_main_sda_t;
  wire mb_clk;
  wire mb_reset;
  wire [31:0]reg0_o_0;
  wire [31:0]reg10_o_0;
  wire [31:0]reg11_o_0;
  wire [31:0]reg1_o_0;
  wire [31:0]reg2_o_0;
  wire [31:0]reg3_o_0;
  wire [31:0]reg4_o_0;
  wire [31:0]reg5_o_0;
  wire [31:0]reg6_o_0;
  wire [31:0]reg7_o_0;
  wire [31:0]reg8_o_0;
  wire [31:0]reg9_o_0;
  wire reg_file_clk;
  wire reg_file_reset;
  wire [31:0]ro_in0_0;
  wire [31:0]ro_in10_0;
  wire [31:0]ro_in11_0;
  wire [31:0]ro_in12_0;
  wire [31:0]ro_in13_0;
  wire [31:0]ro_in14_0;
  wire [31:0]ro_in15_0;
  wire [31:0]ro_in16_0;
  wire [31:0]ro_in17_0;
  wire [31:0]ro_in18_0;
  wire [31:0]ro_in19_0;
  wire [31:0]ro_in1_0;
  wire [31:0]ro_in2_0;
  wire [31:0]ro_in3_0;
  wire [31:0]ro_in4_0;
  wire [31:0]ro_in5_0;
  wire [31:0]ro_in6_0;
  wire [31:0]ro_in7_0;
  wire [31:0]ro_in8_0;
  wire [31:0]ro_in9_0;
  wire [19:0]ro_we_i_0;
  wire rs232_uart_rxd;
  wire rs232_uart_txd;

  IOBUF iic_main_scl_iobuf
       (.I(iic_main_scl_o),
        .IO(iic_main_scl_io),
        .O(iic_main_scl_i),
        .T(iic_main_scl_t));
  IOBUF iic_main_sda_iobuf
       (.I(iic_main_sda_o),
        .IO(iic_main_sda_io),
        .O(iic_main_sda_i),
        .T(iic_main_sda_t));
  microblaze_bd microblaze_bd_i
       (.axi_iic_reset(axi_iic_reset),
        .cpu_wr_pulse_o_0(cpu_wr_pulse_o_0),
        .iic_main_scl_i(iic_main_scl_i),
        .iic_main_scl_o(iic_main_scl_o),
        .iic_main_scl_t(iic_main_scl_t),
        .iic_main_sda_i(iic_main_sda_i),
        .iic_main_sda_o(iic_main_sda_o),
        .iic_main_sda_t(iic_main_sda_t),
        .mb_clk(mb_clk),
        .mb_reset(mb_reset),
        .reg0_o_0(reg0_o_0),
        .reg10_o_0(reg10_o_0),
        .reg11_o_0(reg11_o_0),
        .reg1_o_0(reg1_o_0),
        .reg2_o_0(reg2_o_0),
        .reg3_o_0(reg3_o_0),
        .reg4_o_0(reg4_o_0),
        .reg5_o_0(reg5_o_0),
        .reg6_o_0(reg6_o_0),
        .reg7_o_0(reg7_o_0),
        .reg8_o_0(reg8_o_0),
        .reg9_o_0(reg9_o_0),
        .reg_file_clk(reg_file_clk),
        .reg_file_reset(reg_file_reset),
        .ro_in0_0(ro_in0_0),
        .ro_in10_0(ro_in10_0),
        .ro_in11_0(ro_in11_0),
        .ro_in12_0(ro_in12_0),
        .ro_in13_0(ro_in13_0),
        .ro_in14_0(ro_in14_0),
        .ro_in15_0(ro_in15_0),
        .ro_in16_0(ro_in16_0),
        .ro_in17_0(ro_in17_0),
        .ro_in18_0(ro_in18_0),
        .ro_in19_0(ro_in19_0),
        .ro_in1_0(ro_in1_0),
        .ro_in2_0(ro_in2_0),
        .ro_in3_0(ro_in3_0),
        .ro_in4_0(ro_in4_0),
        .ro_in5_0(ro_in5_0),
        .ro_in6_0(ro_in6_0),
        .ro_in7_0(ro_in7_0),
        .ro_in8_0(ro_in8_0),
        .ro_in9_0(ro_in9_0),
        .ro_we_i_0(ro_we_i_0),
        .rs232_uart_rxd(rs232_uart_rxd),
        .rs232_uart_txd(rs232_uart_txd));
endmodule
