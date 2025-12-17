// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Sun Nov 16 22:09:34 2025
// Host        : coe-ece-capitolpeak running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode synth_stub -rename_top gtwizard_vc709_sfp_optical_quadpll_txonly -prefix
//               gtwizard_vc709_sfp_optical_quadpll_txonly_ gtwizard_vc709_sfp_optical_quadpll_txonly_stub.v
// Design      : gtwizard_vc709_sfp_optical_quadpll_txonly
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7vx690tffg1761-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "gtwizard_vc709_sfp_optical_quadpll_txonly,gtwizard_v3_6_13,{protocol_file=Start_from_scratch}" *)
module gtwizard_vc709_sfp_optical_quadpll_txonly(soft_reset_tx_in, 
  dont_reset_on_data_error_in, q3_clk1_gtrefclk_pad_n_in, q3_clk1_gtrefclk_pad_p_in, 
  gt0_tx_mmcm_lock_out, gt0_tx_fsm_reset_done_out, gt0_rx_fsm_reset_done_out, 
  gt0_data_valid_in, gt1_tx_mmcm_lock_out, gt1_tx_fsm_reset_done_out, 
  gt1_rx_fsm_reset_done_out, gt1_data_valid_in, gt2_tx_mmcm_lock_out, 
  gt2_tx_fsm_reset_done_out, gt2_rx_fsm_reset_done_out, gt2_data_valid_in, 
  gt3_tx_mmcm_lock_out, gt3_tx_fsm_reset_done_out, gt3_rx_fsm_reset_done_out, 
  gt3_data_valid_in, gt0_txusrclk_out, gt0_txusrclk2_out, gt1_txusrclk_out, 
  gt1_txusrclk2_out, gt2_txusrclk_out, gt2_txusrclk2_out, gt3_txusrclk_out, 
  gt3_txusrclk2_out, gt0_eyescanreset_in, gt0_eyescandataerror_out, 
  gt0_eyescantrigger_in, gt0_dmonitorout_out, gt0_rxmonitorout_out, gt0_rxmonitorsel_in, 
  gt0_gtrxreset_in, gt0_gttxreset_in, gt0_txuserrdy_in, gt0_txdata_in, gt0_gthtxn_out, 
  gt0_gthtxp_out, gt0_txoutclkfabric_out, gt0_txoutclkpcs_out, gt0_txresetdone_out, 
  gt1_eyescanreset_in, gt1_eyescandataerror_out, gt1_eyescantrigger_in, 
  gt1_dmonitorout_out, gt1_rxmonitorout_out, gt1_rxmonitorsel_in, gt1_gtrxreset_in, 
  gt1_gttxreset_in, gt1_txuserrdy_in, gt1_txdata_in, gt1_gthtxn_out, gt1_gthtxp_out, 
  gt1_txoutclkfabric_out, gt1_txoutclkpcs_out, gt1_txresetdone_out, gt2_eyescanreset_in, 
  gt2_eyescandataerror_out, gt2_eyescantrigger_in, gt2_dmonitorout_out, 
  gt2_rxmonitorout_out, gt2_rxmonitorsel_in, gt2_gtrxreset_in, gt2_gttxreset_in, 
  gt2_txuserrdy_in, gt2_txdata_in, gt2_gthtxn_out, gt2_gthtxp_out, gt2_txoutclkfabric_out, 
  gt2_txoutclkpcs_out, gt2_txresetdone_out, gt3_eyescanreset_in, 
  gt3_eyescandataerror_out, gt3_eyescantrigger_in, gt3_dmonitorout_out, 
  gt3_rxmonitorout_out, gt3_rxmonitorsel_in, gt3_gtrxreset_in, gt3_gttxreset_in, 
  gt3_txuserrdy_in, gt3_txdata_in, gt3_gthtxn_out, gt3_gthtxp_out, gt3_txoutclkfabric_out, 
  gt3_txoutclkpcs_out, gt3_txresetdone_out, gt0_qplllock_out, gt0_qpllrefclklost_out, 
  gt0_qplloutclk_out, gt0_qplloutrefclk_out, sysclk_in)
/* synthesis syn_black_box black_box_pad_pin="soft_reset_tx_in,dont_reset_on_data_error_in,q3_clk1_gtrefclk_pad_n_in,q3_clk1_gtrefclk_pad_p_in,gt0_tx_mmcm_lock_out,gt0_tx_fsm_reset_done_out,gt0_rx_fsm_reset_done_out,gt0_data_valid_in,gt1_tx_mmcm_lock_out,gt1_tx_fsm_reset_done_out,gt1_rx_fsm_reset_done_out,gt1_data_valid_in,gt2_tx_mmcm_lock_out,gt2_tx_fsm_reset_done_out,gt2_rx_fsm_reset_done_out,gt2_data_valid_in,gt3_tx_mmcm_lock_out,gt3_tx_fsm_reset_done_out,gt3_rx_fsm_reset_done_out,gt3_data_valid_in,gt0_txusrclk_out,gt0_txusrclk2_out,gt1_txusrclk_out,gt1_txusrclk2_out,gt2_txusrclk_out,gt2_txusrclk2_out,gt3_txusrclk_out,gt3_txusrclk2_out,gt0_eyescanreset_in,gt0_eyescandataerror_out,gt0_eyescantrigger_in,gt0_dmonitorout_out[14:0],gt0_rxmonitorout_out[6:0],gt0_rxmonitorsel_in[1:0],gt0_gtrxreset_in,gt0_gttxreset_in,gt0_txuserrdy_in,gt0_txdata_in[31:0],gt0_gthtxn_out,gt0_gthtxp_out,gt0_txoutclkfabric_out,gt0_txoutclkpcs_out,gt0_txresetdone_out,gt1_eyescanreset_in,gt1_eyescandataerror_out,gt1_eyescantrigger_in,gt1_dmonitorout_out[14:0],gt1_rxmonitorout_out[6:0],gt1_rxmonitorsel_in[1:0],gt1_gtrxreset_in,gt1_gttxreset_in,gt1_txuserrdy_in,gt1_txdata_in[31:0],gt1_gthtxn_out,gt1_gthtxp_out,gt1_txoutclkfabric_out,gt1_txoutclkpcs_out,gt1_txresetdone_out,gt2_eyescanreset_in,gt2_eyescandataerror_out,gt2_eyescantrigger_in,gt2_dmonitorout_out[14:0],gt2_rxmonitorout_out[6:0],gt2_rxmonitorsel_in[1:0],gt2_gtrxreset_in,gt2_gttxreset_in,gt2_txuserrdy_in,gt2_txdata_in[31:0],gt2_gthtxn_out,gt2_gthtxp_out,gt2_txoutclkfabric_out,gt2_txoutclkpcs_out,gt2_txresetdone_out,gt3_eyescanreset_in,gt3_eyescandataerror_out,gt3_eyescantrigger_in,gt3_dmonitorout_out[14:0],gt3_rxmonitorout_out[6:0],gt3_rxmonitorsel_in[1:0],gt3_gtrxreset_in,gt3_gttxreset_in,gt3_txuserrdy_in,gt3_txdata_in[31:0],gt3_gthtxn_out,gt3_gthtxp_out,gt3_txoutclkfabric_out,gt3_txoutclkpcs_out,gt3_txresetdone_out,gt0_qplllock_out,gt0_qpllrefclklost_out,gt0_qplloutclk_out,gt0_qplloutrefclk_out,sysclk_in" */;
  input soft_reset_tx_in;
  input dont_reset_on_data_error_in;
  input q3_clk1_gtrefclk_pad_n_in;
  input q3_clk1_gtrefclk_pad_p_in;
  output gt0_tx_mmcm_lock_out;
  output gt0_tx_fsm_reset_done_out;
  output gt0_rx_fsm_reset_done_out;
  input gt0_data_valid_in;
  output gt1_tx_mmcm_lock_out;
  output gt1_tx_fsm_reset_done_out;
  output gt1_rx_fsm_reset_done_out;
  input gt1_data_valid_in;
  output gt2_tx_mmcm_lock_out;
  output gt2_tx_fsm_reset_done_out;
  output gt2_rx_fsm_reset_done_out;
  input gt2_data_valid_in;
  output gt3_tx_mmcm_lock_out;
  output gt3_tx_fsm_reset_done_out;
  output gt3_rx_fsm_reset_done_out;
  input gt3_data_valid_in;
  output gt0_txusrclk_out;
  output gt0_txusrclk2_out;
  output gt1_txusrclk_out;
  output gt1_txusrclk2_out;
  output gt2_txusrclk_out;
  output gt2_txusrclk2_out;
  output gt3_txusrclk_out;
  output gt3_txusrclk2_out;
  input gt0_eyescanreset_in;
  output gt0_eyescandataerror_out;
  input gt0_eyescantrigger_in;
  output [14:0]gt0_dmonitorout_out;
  output [6:0]gt0_rxmonitorout_out;
  input [1:0]gt0_rxmonitorsel_in;
  input gt0_gtrxreset_in;
  input gt0_gttxreset_in;
  input gt0_txuserrdy_in;
  input [31:0]gt0_txdata_in;
  output gt0_gthtxn_out;
  output gt0_gthtxp_out;
  output gt0_txoutclkfabric_out;
  output gt0_txoutclkpcs_out;
  output gt0_txresetdone_out;
  input gt1_eyescanreset_in;
  output gt1_eyescandataerror_out;
  input gt1_eyescantrigger_in;
  output [14:0]gt1_dmonitorout_out;
  output [6:0]gt1_rxmonitorout_out;
  input [1:0]gt1_rxmonitorsel_in;
  input gt1_gtrxreset_in;
  input gt1_gttxreset_in;
  input gt1_txuserrdy_in;
  input [31:0]gt1_txdata_in;
  output gt1_gthtxn_out;
  output gt1_gthtxp_out;
  output gt1_txoutclkfabric_out;
  output gt1_txoutclkpcs_out;
  output gt1_txresetdone_out;
  input gt2_eyescanreset_in;
  output gt2_eyescandataerror_out;
  input gt2_eyescantrigger_in;
  output [14:0]gt2_dmonitorout_out;
  output [6:0]gt2_rxmonitorout_out;
  input [1:0]gt2_rxmonitorsel_in;
  input gt2_gtrxreset_in;
  input gt2_gttxreset_in;
  input gt2_txuserrdy_in;
  input [31:0]gt2_txdata_in;
  output gt2_gthtxn_out;
  output gt2_gthtxp_out;
  output gt2_txoutclkfabric_out;
  output gt2_txoutclkpcs_out;
  output gt2_txresetdone_out;
  input gt3_eyescanreset_in;
  output gt3_eyescandataerror_out;
  input gt3_eyescantrigger_in;
  output [14:0]gt3_dmonitorout_out;
  output [6:0]gt3_rxmonitorout_out;
  input [1:0]gt3_rxmonitorsel_in;
  input gt3_gtrxreset_in;
  input gt3_gttxreset_in;
  input gt3_txuserrdy_in;
  input [31:0]gt3_txdata_in;
  output gt3_gthtxn_out;
  output gt3_gthtxp_out;
  output gt3_txoutclkfabric_out;
  output gt3_txoutclkpcs_out;
  output gt3_txresetdone_out;
  output gt0_qplllock_out;
  output gt0_qpllrefclklost_out;
  output gt0_qplloutclk_out;
  output gt0_qplloutrefclk_out;
  input sysclk_in;
endmodule
