// (c) Copyright 1995-2025 Xilinx, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of Xilinx, Inc. and is protected under U.S. and
// international copyright and other intellectual property
// laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// Xilinx, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) Xilinx shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or Xilinx had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// Xilinx products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of Xilinx products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: user.org:user:AXI4_Lite_Register_File:1.0
// IP Revision: 4

(* X_CORE_INFO = "AXI4_Lite_Register_File_v1_0,Vivado 2021.1" *)
(* CHECK_LICENSE_TYPE = "microblaze_bd_AXI4_Lite_Register_F_0_0,AXI4_Lite_Register_File_v1_0,{}" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module microblaze_bd_AXI4_Lite_Register_F_0_0 (
  reg0_o,
  reg1_o,
  reg2_o,
  reg3_o,
  reg4_o,
  reg5_o,
  reg6_o,
  reg7_o,
  reg8_o,
  reg9_o,
  reg10_o,
  reg11_o,
  cpu_wr_pulse_o,
  ro_we_i,
  ro_in0,
  ro_in1,
  ro_in2,
  ro_in3,
  ro_in4,
  ro_in5,
  ro_in6,
  ro_in7,
  ro_in8,
  ro_in9,
  ro_in10,
  ro_in11,
  ro_in12,
  ro_in13,
  ro_in14,
  ro_in15,
  ro_in16,
  ro_in17,
  ro_in18,
  ro_in19,
  s00_axi_aclk,
  s00_axi_aresetn,
  s00_axi_awaddr,
  s00_axi_awprot,
  s00_axi_awvalid,
  s00_axi_awready,
  s00_axi_wdata,
  s00_axi_wstrb,
  s00_axi_wvalid,
  s00_axi_wready,
  s00_axi_bresp,
  s00_axi_bvalid,
  s00_axi_bready,
  s00_axi_araddr,
  s00_axi_arprot,
  s00_axi_arvalid,
  s00_axi_arready,
  s00_axi_rdata,
  s00_axi_rresp,
  s00_axi_rvalid,
  s00_axi_rready
);

output wire [31 : 0] reg0_o;
output wire [31 : 0] reg1_o;
output wire [31 : 0] reg2_o;
output wire [31 : 0] reg3_o;
output wire [31 : 0] reg4_o;
output wire [31 : 0] reg5_o;
output wire [31 : 0] reg6_o;
output wire [31 : 0] reg7_o;
output wire [31 : 0] reg8_o;
output wire [31 : 0] reg9_o;
output wire [31 : 0] reg10_o;
output wire [31 : 0] reg11_o;
output wire [11 : 0] cpu_wr_pulse_o;
input wire [19 : 0] ro_we_i;
input wire [31 : 0] ro_in0;
input wire [31 : 0] ro_in1;
input wire [31 : 0] ro_in2;
input wire [31 : 0] ro_in3;
input wire [31 : 0] ro_in4;
input wire [31 : 0] ro_in5;
input wire [31 : 0] ro_in6;
input wire [31 : 0] ro_in7;
input wire [31 : 0] ro_in8;
input wire [31 : 0] ro_in9;
input wire [31 : 0] ro_in10;
input wire [31 : 0] ro_in11;
input wire [31 : 0] ro_in12;
input wire [31 : 0] ro_in13;
input wire [31 : 0] ro_in14;
input wire [31 : 0] ro_in15;
input wire [31 : 0] ro_in16;
input wire [31 : 0] ro_in17;
input wire [31 : 0] ro_in18;
input wire [31 : 0] ro_in19;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN microblaze_bd_Clk, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK" *)
input wire s00_axi_aclk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S00_AXI_RST RST" *)
input wire s00_axi_aresetn;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *)
input wire [6 : 0] s00_axi_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *)
input wire [2 : 0] s00_axi_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *)
input wire s00_axi_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *)
output wire s00_axi_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *)
input wire [31 : 0] s00_axi_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *)
input wire [3 : 0] s00_axi_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *)
input wire s00_axi_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *)
output wire s00_axi_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *)
output wire [1 : 0] s00_axi_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *)
output wire s00_axi_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *)
input wire s00_axi_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *)
input wire [6 : 0] s00_axi_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *)
input wire [2 : 0] s00_axi_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *)
input wire s00_axi_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *)
output wire s00_axi_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *)
output wire [31 : 0] s00_axi_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *)
output wire [1 : 0] s00_axi_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *)
output wire s00_axi_rvalid;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 16, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 7, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN microblaze_bd_Clk, NUM_R\
EAD_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *)
input wire s00_axi_rready;

  AXI4_Lite_Register_File_v1_0 #(
    .C_S00_AXI_DATA_WIDTH(32),  // Width of S_AXI data bus
    .C_S00_AXI_ADDR_WIDTH(7),  // Width of S_AXI address bus
    .NUM_RO_REGS(20)
  ) inst (
    .reg0_o(reg0_o),
    .reg1_o(reg1_o),
    .reg2_o(reg2_o),
    .reg3_o(reg3_o),
    .reg4_o(reg4_o),
    .reg5_o(reg5_o),
    .reg6_o(reg6_o),
    .reg7_o(reg7_o),
    .reg8_o(reg8_o),
    .reg9_o(reg9_o),
    .reg10_o(reg10_o),
    .reg11_o(reg11_o),
    .cpu_wr_pulse_o(cpu_wr_pulse_o),
    .ro_we_i(ro_we_i),
    .ro_in0(ro_in0),
    .ro_in1(ro_in1),
    .ro_in2(ro_in2),
    .ro_in3(ro_in3),
    .ro_in4(ro_in4),
    .ro_in5(ro_in5),
    .ro_in6(ro_in6),
    .ro_in7(ro_in7),
    .ro_in8(ro_in8),
    .ro_in9(ro_in9),
    .ro_in10(ro_in10),
    .ro_in11(ro_in11),
    .ro_in12(ro_in12),
    .ro_in13(ro_in13),
    .ro_in14(ro_in14),
    .ro_in15(ro_in15),
    .ro_in16(ro_in16),
    .ro_in17(ro_in17),
    .ro_in18(ro_in18),
    .ro_in19(ro_in19),
    .s00_axi_aclk(s00_axi_aclk),
    .s00_axi_aresetn(s00_axi_aresetn),
    .s00_axi_awaddr(s00_axi_awaddr),
    .s00_axi_awprot(s00_axi_awprot),
    .s00_axi_awvalid(s00_axi_awvalid),
    .s00_axi_awready(s00_axi_awready),
    .s00_axi_wdata(s00_axi_wdata),
    .s00_axi_wstrb(s00_axi_wstrb),
    .s00_axi_wvalid(s00_axi_wvalid),
    .s00_axi_wready(s00_axi_wready),
    .s00_axi_bresp(s00_axi_bresp),
    .s00_axi_bvalid(s00_axi_bvalid),
    .s00_axi_bready(s00_axi_bready),
    .s00_axi_araddr(s00_axi_araddr),
    .s00_axi_arprot(s00_axi_arprot),
    .s00_axi_arvalid(s00_axi_arvalid),
    .s00_axi_arready(s00_axi_arready),
    .s00_axi_rdata(s00_axi_rdata),
    .s00_axi_rresp(s00_axi_rresp),
    .s00_axi_rvalid(s00_axi_rvalid),
    .s00_axi_rready(s00_axi_rready)
  );
endmodule
