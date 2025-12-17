
################################################################
# This is a generated script based on design: microblaze_bd
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2021.1
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_gid_msg -ssname BD::TCL -id 2041 -severity "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source microblaze_bd_script.tcl

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7vx690tffg1761-2
   set_property BOARD_PART xilinx.com:vc709:part0:1.8 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name microblaze_bd

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################


# Hierarchical cell: microblaze_0_local_memory
proc create_hier_cell_microblaze_0_local_memory { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_microblaze_0_local_memory() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode MirroredMaster -vlnv xilinx.com:interface:lmb_rtl:1.0 DLMB

  create_bd_intf_pin -mode MirroredMaster -vlnv xilinx.com:interface:lmb_rtl:1.0 ILMB


  # Create pins
  create_bd_pin -dir I -type clk Clk
  create_bd_pin -dir I -type rst SYS_Rst

  # Create instance: dlmb_bram_if_cntlr, and set properties
  set dlmb_bram_if_cntlr [ create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_bram_if_cntlr:4.0 dlmb_bram_if_cntlr ]
  set_property -dict [ list \
   CONFIG.C_ECC {0} \
 ] $dlmb_bram_if_cntlr

  # Create instance: dlmb_v10, and set properties
  set dlmb_v10 [ create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_v10:3.0 dlmb_v10 ]

  # Create instance: ilmb_bram_if_cntlr, and set properties
  set ilmb_bram_if_cntlr [ create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_bram_if_cntlr:4.0 ilmb_bram_if_cntlr ]
  set_property -dict [ list \
   CONFIG.C_ECC {0} \
 ] $ilmb_bram_if_cntlr

  # Create instance: ilmb_v10, and set properties
  set ilmb_v10 [ create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_v10:3.0 ilmb_v10 ]

  # Create instance: lmb_bram, and set properties
  set lmb_bram [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 lmb_bram ]
  set_property -dict [ list \
   CONFIG.Memory_Type {True_Dual_Port_RAM} \
   CONFIG.use_bram_block {BRAM_Controller} \
 ] $lmb_bram

  # Create interface connections
  connect_bd_intf_net -intf_net microblaze_0_dlmb [get_bd_intf_pins DLMB] [get_bd_intf_pins dlmb_v10/LMB_M]
  connect_bd_intf_net -intf_net microblaze_0_dlmb_bus [get_bd_intf_pins dlmb_bram_if_cntlr/SLMB] [get_bd_intf_pins dlmb_v10/LMB_Sl_0]
  connect_bd_intf_net -intf_net microblaze_0_dlmb_cntlr [get_bd_intf_pins dlmb_bram_if_cntlr/BRAM_PORT] [get_bd_intf_pins lmb_bram/BRAM_PORTA]
  connect_bd_intf_net -intf_net microblaze_0_ilmb [get_bd_intf_pins ILMB] [get_bd_intf_pins ilmb_v10/LMB_M]
  connect_bd_intf_net -intf_net microblaze_0_ilmb_bus [get_bd_intf_pins ilmb_bram_if_cntlr/SLMB] [get_bd_intf_pins ilmb_v10/LMB_Sl_0]
  connect_bd_intf_net -intf_net microblaze_0_ilmb_cntlr [get_bd_intf_pins ilmb_bram_if_cntlr/BRAM_PORT] [get_bd_intf_pins lmb_bram/BRAM_PORTB]

  # Create port connections
  connect_bd_net -net SYS_Rst_1 [get_bd_pins SYS_Rst] [get_bd_pins dlmb_bram_if_cntlr/LMB_Rst] [get_bd_pins dlmb_v10/SYS_Rst] [get_bd_pins ilmb_bram_if_cntlr/LMB_Rst] [get_bd_pins ilmb_v10/SYS_Rst]
  connect_bd_net -net microblaze_0_Clk [get_bd_pins Clk] [get_bd_pins dlmb_bram_if_cntlr/LMB_Clk] [get_bd_pins dlmb_v10/LMB_Clk] [get_bd_pins ilmb_bram_if_cntlr/LMB_Clk] [get_bd_pins ilmb_v10/LMB_Clk]

  # Restore current instance
  current_bd_instance $oldCurInst
}


# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports
  set iic_main [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:iic_rtl:1.0 iic_main ]

  set rs232_uart [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:uart_rtl:1.0 rs232_uart ]


  # Create ports
  set axi_iic_reset [ create_bd_port -dir O -from 0 -to 0 axi_iic_reset ]
  set cpu_wr_pulse_o_0 [ create_bd_port -dir O -from 11 -to 0 cpu_wr_pulse_o_0 ]
  set mb_clk [ create_bd_port -dir I -type clk -freq_hz 100000000 mb_clk ]
  set mb_reset [ create_bd_port -dir I -type rst mb_reset ]
  set_property -dict [ list \
   CONFIG.POLARITY {ACTIVE_HIGH} \
 ] $mb_reset
  set reg0_o_0 [ create_bd_port -dir O -from 31 -to 0 reg0_o_0 ]
  set reg10_o_0 [ create_bd_port -dir O -from 31 -to 0 reg10_o_0 ]
  set reg11_o_0 [ create_bd_port -dir O -from 31 -to 0 reg11_o_0 ]
  set reg1_o_0 [ create_bd_port -dir O -from 31 -to 0 reg1_o_0 ]
  set reg2_o_0 [ create_bd_port -dir O -from 31 -to 0 reg2_o_0 ]
  set reg3_o_0 [ create_bd_port -dir O -from 31 -to 0 reg3_o_0 ]
  set reg4_o_0 [ create_bd_port -dir O -from 31 -to 0 reg4_o_0 ]
  set reg5_o_0 [ create_bd_port -dir O -from 31 -to 0 reg5_o_0 ]
  set reg6_o_0 [ create_bd_port -dir O -from 31 -to 0 reg6_o_0 ]
  set reg7_o_0 [ create_bd_port -dir O -from 31 -to 0 reg7_o_0 ]
  set reg8_o_0 [ create_bd_port -dir O -from 31 -to 0 reg8_o_0 ]
  set reg9_o_0 [ create_bd_port -dir O -from 31 -to 0 reg9_o_0 ]
  set reg_file_clk [ create_bd_port -dir I -type clk reg_file_clk ]
  set reg_file_reset [ create_bd_port -dir I -type rst reg_file_reset ]
  set ro_in0_0 [ create_bd_port -dir I -from 31 -to 0 ro_in0_0 ]
  set ro_in10_0 [ create_bd_port -dir I -from 31 -to 0 ro_in10_0 ]
  set ro_in11_0 [ create_bd_port -dir I -from 31 -to 0 ro_in11_0 ]
  set ro_in12_0 [ create_bd_port -dir I -from 31 -to 0 ro_in12_0 ]
  set ro_in13_0 [ create_bd_port -dir I -from 31 -to 0 ro_in13_0 ]
  set ro_in14_0 [ create_bd_port -dir I -from 31 -to 0 ro_in14_0 ]
  set ro_in15_0 [ create_bd_port -dir I -from 31 -to 0 ro_in15_0 ]
  set ro_in16_0 [ create_bd_port -dir I -from 31 -to 0 ro_in16_0 ]
  set ro_in17_0 [ create_bd_port -dir I -from 31 -to 0 ro_in17_0 ]
  set ro_in18_0 [ create_bd_port -dir I -from 31 -to 0 ro_in18_0 ]
  set ro_in19_0 [ create_bd_port -dir I -from 31 -to 0 ro_in19_0 ]
  set ro_in1_0 [ create_bd_port -dir I -from 31 -to 0 ro_in1_0 ]
  set ro_in2_0 [ create_bd_port -dir I -from 31 -to 0 ro_in2_0 ]
  set ro_in3_0 [ create_bd_port -dir I -from 31 -to 0 ro_in3_0 ]
  set ro_in4_0 [ create_bd_port -dir I -from 31 -to 0 ro_in4_0 ]
  set ro_in5_0 [ create_bd_port -dir I -from 31 -to 0 ro_in5_0 ]
  set ro_in6_0 [ create_bd_port -dir I -from 31 -to 0 ro_in6_0 ]
  set ro_in7_0 [ create_bd_port -dir I -from 31 -to 0 ro_in7_0 ]
  set ro_in8_0 [ create_bd_port -dir I -from 31 -to 0 ro_in8_0 ]
  set ro_in9_0 [ create_bd_port -dir I -from 31 -to 0 ro_in9_0 ]
  set ro_we_i_0 [ create_bd_port -dir I -from 19 -to 0 ro_we_i_0 ]

  # Create instance: AXI4_Lite_Register_F_0, and set properties
  set AXI4_Lite_Register_F_0 [ create_bd_cell -type ip -vlnv user.org:user:AXI4_Lite_Register_File:1.0 AXI4_Lite_Register_F_0 ]

  # Create instance: axi_iic_0, and set properties
  set axi_iic_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_iic:2.1 axi_iic_0 ]
  set_property -dict [ list \
   CONFIG.C_DEFAULT_VALUE {0xFF} \
   CONFIG.IIC_BOARD_INTERFACE {iic_main} \
   CONFIG.USE_BOARD_FLOW {true} \
 ] $axi_iic_0

  # Create instance: axi_interconnect_0, and set properties
  set axi_interconnect_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_interconnect:2.1 axi_interconnect_0 ]
  set_property -dict [ list \
   CONFIG.NUM_MI {3} \
 ] $axi_interconnect_0

  # Create instance: axi_uartlite_0, and set properties
  set axi_uartlite_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_uartlite:2.0 axi_uartlite_0 ]
  set_property -dict [ list \
   CONFIG.C_BAUDRATE {115200} \
   CONFIG.C_ODD_PARITY {0} \
   CONFIG.C_S_AXI_ACLK_FREQ_HZ {200000000} \
   CONFIG.C_S_AXI_ACLK_FREQ_HZ_d {200.0} \
   CONFIG.C_USE_PARITY {0} \
   CONFIG.PARITY {No_Parity} \
   CONFIG.UARTLITE_BOARD_INTERFACE {rs232_uart} \
   CONFIG.USE_BOARD_FLOW {true} \
 ] $axi_uartlite_0

  # Create instance: mdm_1, and set properties
  set mdm_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:mdm:3.2 mdm_1 ]

  # Create instance: microblaze_0, and set properties
  set microblaze_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:microblaze:11.0 microblaze_0 ]
  set_property -dict [ list \
   CONFIG.C_DEBUG_ENABLED {1} \
   CONFIG.C_D_AXI {1} \
   CONFIG.C_D_LMB {1} \
   CONFIG.C_I_LMB {1} \
 ] $microblaze_0

  # Create instance: microblaze_0_local_memory
  create_hier_cell_microblaze_0_local_memory [current_bd_instance .] microblaze_0_local_memory

  # Create instance: proc_sys_reset_0, and set properties
  set proc_sys_reset_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 proc_sys_reset_0 ]

  # Create instance: rst_Clk_100M, and set properties
  set rst_Clk_100M [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 rst_Clk_100M ]
  set_property -dict [ list \
   CONFIG.RESET_BOARD_INTERFACE {reset} \
   CONFIG.USE_BOARD_FLOW {true} \
 ] $rst_Clk_100M

  # Create instance: system_ila_0, and set properties
  set system_ila_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:system_ila:1.1 system_ila_0 ]
  set_property -dict [ list \
   CONFIG.ALL_PROBE_SAME_MU {false} \
   CONFIG.C_BRAM_CNT {7.5} \
   CONFIG.C_DATA_DEPTH {131072} \
   CONFIG.C_MON_TYPE {INTERFACE} \
   CONFIG.C_NUM_MONITOR_SLOTS {1} \
   CONFIG.C_SLOT_0_INTF_TYPE {xilinx.com:interface:uart_rtl:1.0} \
   CONFIG.C_SLOT_0_TYPE {0} \
 ] $system_ila_0

  # Create interface connections
  connect_bd_intf_net -intf_net axi_iic_0_IIC [get_bd_intf_ports iic_main] [get_bd_intf_pins axi_iic_0/IIC]
  connect_bd_intf_net -intf_net axi_interconnect_0_M00_AXI [get_bd_intf_pins axi_interconnect_0/M00_AXI] [get_bd_intf_pins axi_uartlite_0/S_AXI]
  connect_bd_intf_net -intf_net axi_interconnect_0_M01_AXI [get_bd_intf_pins axi_iic_0/S_AXI] [get_bd_intf_pins axi_interconnect_0/M01_AXI]
  connect_bd_intf_net -intf_net axi_interconnect_0_M02_AXI [get_bd_intf_pins AXI4_Lite_Register_F_0/S00_AXI] [get_bd_intf_pins axi_interconnect_0/M02_AXI]
  connect_bd_intf_net -intf_net axi_uartlite_0_UART [get_bd_intf_ports rs232_uart] [get_bd_intf_pins axi_uartlite_0/UART]
connect_bd_intf_net -intf_net [get_bd_intf_nets axi_uartlite_0_UART] [get_bd_intf_ports rs232_uart] [get_bd_intf_pins system_ila_0/SLOT_0_UART]
  set_property HDL_ATTRIBUTE.DEBUG {true} [get_bd_intf_nets axi_uartlite_0_UART]
  connect_bd_intf_net -intf_net microblaze_0_M_AXI_DP [get_bd_intf_pins axi_interconnect_0/S00_AXI] [get_bd_intf_pins microblaze_0/M_AXI_DP]
  connect_bd_intf_net -intf_net microblaze_0_debug [get_bd_intf_pins mdm_1/MBDEBUG_0] [get_bd_intf_pins microblaze_0/DEBUG]
  connect_bd_intf_net -intf_net microblaze_0_dlmb_1 [get_bd_intf_pins microblaze_0/DLMB] [get_bd_intf_pins microblaze_0_local_memory/DLMB]
  connect_bd_intf_net -intf_net microblaze_0_ilmb_1 [get_bd_intf_pins microblaze_0/ILMB] [get_bd_intf_pins microblaze_0_local_memory/ILMB]

  # Create port connections
  connect_bd_net -net AXI4_Lite_Register_F_0_cpu_wr_pulse_o [get_bd_ports cpu_wr_pulse_o_0] [get_bd_pins AXI4_Lite_Register_F_0/cpu_wr_pulse_o]
  connect_bd_net -net AXI4_Lite_Register_F_0_reg0_o [get_bd_ports reg0_o_0] [get_bd_pins AXI4_Lite_Register_F_0/reg0_o]
  connect_bd_net -net AXI4_Lite_Register_F_0_reg10_o [get_bd_ports reg10_o_0] [get_bd_pins AXI4_Lite_Register_F_0/reg10_o]
  connect_bd_net -net AXI4_Lite_Register_F_0_reg11_o [get_bd_ports reg11_o_0] [get_bd_pins AXI4_Lite_Register_F_0/reg11_o]
  connect_bd_net -net AXI4_Lite_Register_F_0_reg1_o [get_bd_ports reg1_o_0] [get_bd_pins AXI4_Lite_Register_F_0/reg1_o]
  connect_bd_net -net AXI4_Lite_Register_F_0_reg2_o [get_bd_ports reg2_o_0] [get_bd_pins AXI4_Lite_Register_F_0/reg2_o]
  connect_bd_net -net AXI4_Lite_Register_F_0_reg3_o [get_bd_ports reg3_o_0] [get_bd_pins AXI4_Lite_Register_F_0/reg3_o]
  connect_bd_net -net AXI4_Lite_Register_F_0_reg4_o [get_bd_ports reg4_o_0] [get_bd_pins AXI4_Lite_Register_F_0/reg4_o]
  connect_bd_net -net AXI4_Lite_Register_F_0_reg5_o [get_bd_ports reg5_o_0] [get_bd_pins AXI4_Lite_Register_F_0/reg5_o]
  connect_bd_net -net AXI4_Lite_Register_F_0_reg6_o [get_bd_ports reg6_o_0] [get_bd_pins AXI4_Lite_Register_F_0/reg6_o]
  connect_bd_net -net AXI4_Lite_Register_F_0_reg7_o [get_bd_ports reg7_o_0] [get_bd_pins AXI4_Lite_Register_F_0/reg7_o]
  connect_bd_net -net AXI4_Lite_Register_F_0_reg8_o [get_bd_ports reg8_o_0] [get_bd_pins AXI4_Lite_Register_F_0/reg8_o]
  connect_bd_net -net AXI4_Lite_Register_F_0_reg9_o [get_bd_ports reg9_o_0] [get_bd_pins AXI4_Lite_Register_F_0/reg9_o]
  connect_bd_net -net axi_iic_0_gpo [get_bd_ports axi_iic_reset] [get_bd_pins axi_iic_0/gpo]
  connect_bd_net -net ext_reset_in_0_1 [get_bd_ports reg_file_reset] [get_bd_pins proc_sys_reset_0/ext_reset_in]
  connect_bd_net -net mdm_1_debug_sys_rst [get_bd_pins mdm_1/Debug_SYS_Rst] [get_bd_pins rst_Clk_100M/mb_debug_sys_rst]
  connect_bd_net -net microblaze_0_Clk [get_bd_ports mb_clk] [get_bd_pins AXI4_Lite_Register_F_0/s00_axi_aclk] [get_bd_pins axi_iic_0/s_axi_aclk] [get_bd_pins axi_interconnect_0/ACLK] [get_bd_pins axi_interconnect_0/M00_ACLK] [get_bd_pins axi_interconnect_0/M01_ACLK] [get_bd_pins axi_interconnect_0/M02_ACLK] [get_bd_pins axi_interconnect_0/S00_ACLK] [get_bd_pins axi_uartlite_0/s_axi_aclk] [get_bd_pins microblaze_0/Clk] [get_bd_pins microblaze_0_local_memory/Clk] [get_bd_pins proc_sys_reset_0/slowest_sync_clk] [get_bd_pins rst_Clk_100M/slowest_sync_clk] [get_bd_pins system_ila_0/clk]
  connect_bd_net -net reset_1 [get_bd_ports mb_reset] [get_bd_pins rst_Clk_100M/ext_reset_in]
  connect_bd_net -net ro_in0_0_1 [get_bd_ports ro_in0_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in0]
  connect_bd_net -net ro_in10_0_1 [get_bd_ports ro_in10_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in10]
  connect_bd_net -net ro_in11_0_1 [get_bd_ports ro_in11_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in11]
  connect_bd_net -net ro_in12_0_1 [get_bd_ports ro_in12_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in12]
  connect_bd_net -net ro_in13_0_1 [get_bd_ports ro_in13_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in13]
  connect_bd_net -net ro_in14_0_1 [get_bd_ports ro_in14_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in14]
  connect_bd_net -net ro_in15_0_1 [get_bd_ports ro_in15_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in15]
  connect_bd_net -net ro_in16_0_1 [get_bd_ports ro_in16_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in16]
  connect_bd_net -net ro_in17_0_1 [get_bd_ports ro_in17_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in17]
  connect_bd_net -net ro_in18_0_1 [get_bd_ports ro_in18_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in18]
  connect_bd_net -net ro_in19_0_1 [get_bd_ports ro_in19_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in19]
  connect_bd_net -net ro_in1_0_1 [get_bd_ports ro_in1_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in1]
  connect_bd_net -net ro_in2_0_1 [get_bd_ports ro_in2_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in2]
  connect_bd_net -net ro_in3_0_1 [get_bd_ports ro_in3_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in3]
  connect_bd_net -net ro_in4_0_1 [get_bd_ports ro_in4_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in4]
  connect_bd_net -net ro_in5_0_1 [get_bd_ports ro_in5_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in5]
  connect_bd_net -net ro_in6_0_1 [get_bd_ports ro_in6_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in6]
  connect_bd_net -net ro_in7_0_1 [get_bd_ports ro_in7_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in7]
  connect_bd_net -net ro_in8_0_1 [get_bd_ports ro_in8_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in8]
  connect_bd_net -net ro_in9_0_1 [get_bd_ports ro_in9_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_in9]
  connect_bd_net -net ro_we_i_0_1 [get_bd_ports ro_we_i_0] [get_bd_pins AXI4_Lite_Register_F_0/ro_we_i]
  connect_bd_net -net rst_Clk_100M_bus_struct_reset [get_bd_pins microblaze_0_local_memory/SYS_Rst] [get_bd_pins rst_Clk_100M/bus_struct_reset]
  connect_bd_net -net rst_Clk_100M_mb_reset [get_bd_pins microblaze_0/Reset] [get_bd_pins rst_Clk_100M/mb_reset]
  connect_bd_net -net rst_Clk_100M_peripheral_aresetn [get_bd_pins AXI4_Lite_Register_F_0/s00_axi_aresetn] [get_bd_pins axi_iic_0/s_axi_aresetn] [get_bd_pins axi_interconnect_0/ARESETN] [get_bd_pins axi_interconnect_0/M00_ARESETN] [get_bd_pins axi_interconnect_0/M01_ARESETN] [get_bd_pins axi_interconnect_0/M02_ARESETN] [get_bd_pins axi_interconnect_0/S00_ARESETN] [get_bd_pins axi_uartlite_0/s_axi_aresetn] [get_bd_pins rst_Clk_100M/peripheral_aresetn]

  # Create address segments
  assign_bd_address -offset 0x44A00000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs AXI4_Lite_Register_F_0/S00_AXI/S00_AXI_reg] -force
  assign_bd_address -offset 0x40800000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs axi_iic_0/S_AXI/Reg] -force
  assign_bd_address -offset 0x40600000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs axi_uartlite_0/S_AXI/Reg] -force
  assign_bd_address -offset 0x00000000 -range 0x00020000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs microblaze_0_local_memory/dlmb_bram_if_cntlr/SLMB/Mem] -force
  assign_bd_address -offset 0x00000000 -range 0x00020000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs microblaze_0_local_memory/ilmb_bram_if_cntlr/SLMB/Mem] -force


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


