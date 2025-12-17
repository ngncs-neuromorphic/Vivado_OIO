-- Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
-- Date        : Sat Nov 15 01:45:25 2025
-- Host        : coe-ece-capitolpeak running 64-bit Ubuntu 20.04.6 LTS
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ microblaze_bd_AXI4_Lite_Register_F_0_0_stub.vhdl
-- Design      : microblaze_bd_AXI4_Lite_Register_F_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7vx690tffg1761-2
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    reg0_o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    reg1_o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    reg2_o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    reg3_o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    reg4_o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    reg5_o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    reg6_o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    reg7_o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    reg8_o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    reg9_o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    reg10_o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    reg11_o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    cpu_wr_pulse_o : out STD_LOGIC_VECTOR ( 11 downto 0 );
    ro_we_i : in STD_LOGIC_VECTOR ( 19 downto 0 );
    ro_in0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in2 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in3 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in4 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in5 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in6 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in7 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in8 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in9 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in10 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in11 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in12 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in13 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in14 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in15 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in16 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in17 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in18 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    ro_in19 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 6 downto 0 );
    s00_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 6 downto 0 );
    s00_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "reg0_o[31:0],reg1_o[31:0],reg2_o[31:0],reg3_o[31:0],reg4_o[31:0],reg5_o[31:0],reg6_o[31:0],reg7_o[31:0],reg8_o[31:0],reg9_o[31:0],reg10_o[31:0],reg11_o[31:0],cpu_wr_pulse_o[11:0],ro_we_i[19:0],ro_in0[31:0],ro_in1[31:0],ro_in2[31:0],ro_in3[31:0],ro_in4[31:0],ro_in5[31:0],ro_in6[31:0],ro_in7[31:0],ro_in8[31:0],ro_in9[31:0],ro_in10[31:0],ro_in11[31:0],ro_in12[31:0],ro_in13[31:0],ro_in14[31:0],ro_in15[31:0],ro_in16[31:0],ro_in17[31:0],ro_in18[31:0],ro_in19[31:0],s00_axi_aclk,s00_axi_aresetn,s00_axi_awaddr[6:0],s00_axi_awprot[2:0],s00_axi_awvalid,s00_axi_awready,s00_axi_wdata[31:0],s00_axi_wstrb[3:0],s00_axi_wvalid,s00_axi_wready,s00_axi_bresp[1:0],s00_axi_bvalid,s00_axi_bready,s00_axi_araddr[6:0],s00_axi_arprot[2:0],s00_axi_arvalid,s00_axi_arready,s00_axi_rdata[31:0],s00_axi_rresp[1:0],s00_axi_rvalid,s00_axi_rready";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "AXI4_Lite_Register_File_v1_0,Vivado 2021.1";
begin
end;
