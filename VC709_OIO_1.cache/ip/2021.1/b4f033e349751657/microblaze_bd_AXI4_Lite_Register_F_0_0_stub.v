// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Sat Nov 15 01:45:25 2025
// Host        : coe-ece-capitolpeak running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ microblaze_bd_AXI4_Lite_Register_F_0_0_stub.v
// Design      : microblaze_bd_AXI4_Lite_Register_F_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7vx690tffg1761-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "AXI4_Lite_Register_File_v1_0,Vivado 2021.1" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(reg0_o, reg1_o, reg2_o, reg3_o, reg4_o, reg5_o, 
  reg6_o, reg7_o, reg8_o, reg9_o, reg10_o, reg11_o, cpu_wr_pulse_o, ro_we_i, ro_in0, ro_in1, ro_in2, 
  ro_in3, ro_in4, ro_in5, ro_in6, ro_in7, ro_in8, ro_in9, ro_in10, ro_in11, ro_in12, ro_in13, ro_in14, 
  ro_in15, ro_in16, ro_in17, ro_in18, ro_in19, s00_axi_aclk, s00_axi_aresetn, s00_axi_awaddr, 
  s00_axi_awprot, s00_axi_awvalid, s00_axi_awready, s00_axi_wdata, s00_axi_wstrb, 
  s00_axi_wvalid, s00_axi_wready, s00_axi_bresp, s00_axi_bvalid, s00_axi_bready, 
  s00_axi_araddr, s00_axi_arprot, s00_axi_arvalid, s00_axi_arready, s00_axi_rdata, 
  s00_axi_rresp, s00_axi_rvalid, s00_axi_rready)
/* synthesis syn_black_box black_box_pad_pin="reg0_o[31:0],reg1_o[31:0],reg2_o[31:0],reg3_o[31:0],reg4_o[31:0],reg5_o[31:0],reg6_o[31:0],reg7_o[31:0],reg8_o[31:0],reg9_o[31:0],reg10_o[31:0],reg11_o[31:0],cpu_wr_pulse_o[11:0],ro_we_i[19:0],ro_in0[31:0],ro_in1[31:0],ro_in2[31:0],ro_in3[31:0],ro_in4[31:0],ro_in5[31:0],ro_in6[31:0],ro_in7[31:0],ro_in8[31:0],ro_in9[31:0],ro_in10[31:0],ro_in11[31:0],ro_in12[31:0],ro_in13[31:0],ro_in14[31:0],ro_in15[31:0],ro_in16[31:0],ro_in17[31:0],ro_in18[31:0],ro_in19[31:0],s00_axi_aclk,s00_axi_aresetn,s00_axi_awaddr[6:0],s00_axi_awprot[2:0],s00_axi_awvalid,s00_axi_awready,s00_axi_wdata[31:0],s00_axi_wstrb[3:0],s00_axi_wvalid,s00_axi_wready,s00_axi_bresp[1:0],s00_axi_bvalid,s00_axi_bready,s00_axi_araddr[6:0],s00_axi_arprot[2:0],s00_axi_arvalid,s00_axi_arready,s00_axi_rdata[31:0],s00_axi_rresp[1:0],s00_axi_rvalid,s00_axi_rready" */;
  output [31:0]reg0_o;
  output [31:0]reg1_o;
  output [31:0]reg2_o;
  output [31:0]reg3_o;
  output [31:0]reg4_o;
  output [31:0]reg5_o;
  output [31:0]reg6_o;
  output [31:0]reg7_o;
  output [31:0]reg8_o;
  output [31:0]reg9_o;
  output [31:0]reg10_o;
  output [31:0]reg11_o;
  output [11:0]cpu_wr_pulse_o;
  input [19:0]ro_we_i;
  input [31:0]ro_in0;
  input [31:0]ro_in1;
  input [31:0]ro_in2;
  input [31:0]ro_in3;
  input [31:0]ro_in4;
  input [31:0]ro_in5;
  input [31:0]ro_in6;
  input [31:0]ro_in7;
  input [31:0]ro_in8;
  input [31:0]ro_in9;
  input [31:0]ro_in10;
  input [31:0]ro_in11;
  input [31:0]ro_in12;
  input [31:0]ro_in13;
  input [31:0]ro_in14;
  input [31:0]ro_in15;
  input [31:0]ro_in16;
  input [31:0]ro_in17;
  input [31:0]ro_in18;
  input [31:0]ro_in19;
  input s00_axi_aclk;
  input s00_axi_aresetn;
  input [6:0]s00_axi_awaddr;
  input [2:0]s00_axi_awprot;
  input s00_axi_awvalid;
  output s00_axi_awready;
  input [31:0]s00_axi_wdata;
  input [3:0]s00_axi_wstrb;
  input s00_axi_wvalid;
  output s00_axi_wready;
  output [1:0]s00_axi_bresp;
  output s00_axi_bvalid;
  input s00_axi_bready;
  input [6:0]s00_axi_araddr;
  input [2:0]s00_axi_arprot;
  input s00_axi_arvalid;
  output s00_axi_arready;
  output [31:0]s00_axi_rdata;
  output [1:0]s00_axi_rresp;
  output s00_axi_rvalid;
  input s00_axi_rready;
endmodule
