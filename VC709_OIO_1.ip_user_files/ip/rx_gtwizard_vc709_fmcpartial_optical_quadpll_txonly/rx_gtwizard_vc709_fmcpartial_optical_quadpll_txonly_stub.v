// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2021.1 (lin64) Build 3247384 Thu Jun 10 19:36:07 MDT 2021
// Date        : Sun Nov 16 21:32:07 2025
// Host        : coe-ece-capitolpeak running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode synth_stub
//               /home/jkincaid/Xilinx/Vivado/2021.1/VC709_Optical_Base/VC709_OIO_1/VC709_OIO_1.gen/sources_1/ip/rx_gtwizard_vc709_fmcpartial_optical_quadpll_txonly/rx_gtwizard_vc709_fmcpartial_optical_quadpll_txonly_stub.v
// Design      : rx_gtwizard_vc709_fmcpartial_optical_quadpll_txonly
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7vx690tffg1761-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "rx_gtwizard_vc709_fmcpartial_optical_quadpll_txonly,gtwizard_v3_6_13,{protocol_file=Start_from_scratch}" *)
module rx_gtwizard_vc709_fmcpartial_optical_quadpll_txonly(sysclk_in, soft_reset_rx_in, 
  dont_reset_on_data_error_in, gt0_tx_fsm_reset_done_out, gt0_rx_fsm_reset_done_out, 
  gt0_data_valid_in, gt1_tx_fsm_reset_done_out, gt1_rx_fsm_reset_done_out, 
  gt1_data_valid_in, gt2_tx_fsm_reset_done_out, gt2_rx_fsm_reset_done_out, 
  gt2_data_valid_in, gt3_tx_fsm_reset_done_out, gt3_rx_fsm_reset_done_out, 
  gt3_data_valid_in, gt4_tx_fsm_reset_done_out, gt4_rx_fsm_reset_done_out, 
  gt4_data_valid_in, gt5_tx_fsm_reset_done_out, gt5_rx_fsm_reset_done_out, 
  gt5_data_valid_in, gt6_tx_fsm_reset_done_out, gt6_rx_fsm_reset_done_out, 
  gt6_data_valid_in, gt7_tx_fsm_reset_done_out, gt7_rx_fsm_reset_done_out, 
  gt7_data_valid_in, gt0_cpllfbclklost_out, gt0_cplllock_out, gt0_cplllockdetclk_in, 
  gt0_cpllreset_in, gt0_gtrefclk0_in, gt0_gtrefclk1_in, gt0_drpclk_in, gt0_eyescanreset_in, 
  gt0_rxuserrdy_in, gt0_eyescandataerror_out, gt0_eyescantrigger_in, gt0_rxslide_in, 
  gt0_dmonitorout_out, gt0_rxusrclk_in, gt0_rxusrclk2_in, gt0_rxdata_out, gt0_gthrxn_in, 
  gt0_rxmonitorout_out, gt0_rxmonitorsel_in, gt0_rxoutclk_out, gt0_rxoutclkfabric_out, 
  gt0_gtrxreset_in, gt0_gthrxp_in, gt0_rxresetdone_out, gt0_gttxreset_in, 
  gt1_cpllfbclklost_out, gt1_cplllock_out, gt1_cplllockdetclk_in, gt1_cpllreset_in, 
  gt1_gtrefclk0_in, gt1_gtrefclk1_in, gt1_drpclk_in, gt1_eyescanreset_in, gt1_rxuserrdy_in, 
  gt1_eyescandataerror_out, gt1_eyescantrigger_in, gt1_rxslide_in, gt1_dmonitorout_out, 
  gt1_rxusrclk_in, gt1_rxusrclk2_in, gt1_rxdata_out, gt1_gthrxn_in, gt1_rxmonitorout_out, 
  gt1_rxmonitorsel_in, gt1_rxoutclk_out, gt1_rxoutclkfabric_out, gt1_gtrxreset_in, 
  gt1_gthrxp_in, gt1_rxresetdone_out, gt1_gttxreset_in, gt2_cpllfbclklost_out, 
  gt2_cplllock_out, gt2_cplllockdetclk_in, gt2_cpllreset_in, gt2_gtrefclk0_in, 
  gt2_gtrefclk1_in, gt2_drpclk_in, gt2_eyescanreset_in, gt2_rxuserrdy_in, 
  gt2_eyescandataerror_out, gt2_eyescantrigger_in, gt2_rxslide_in, gt2_dmonitorout_out, 
  gt2_rxusrclk_in, gt2_rxusrclk2_in, gt2_rxdata_out, gt2_gthrxn_in, gt2_rxmonitorout_out, 
  gt2_rxmonitorsel_in, gt2_rxoutclk_out, gt2_rxoutclkfabric_out, gt2_gtrxreset_in, 
  gt2_gthrxp_in, gt2_rxresetdone_out, gt2_gttxreset_in, gt3_cpllfbclklost_out, 
  gt3_cplllock_out, gt3_cplllockdetclk_in, gt3_cpllreset_in, gt3_gtrefclk0_in, 
  gt3_gtrefclk1_in, gt3_drpclk_in, gt3_eyescanreset_in, gt3_rxuserrdy_in, 
  gt3_eyescandataerror_out, gt3_eyescantrigger_in, gt3_rxslide_in, gt3_dmonitorout_out, 
  gt3_rxusrclk_in, gt3_rxusrclk2_in, gt3_rxdata_out, gt3_gthrxn_in, gt3_rxmonitorout_out, 
  gt3_rxmonitorsel_in, gt3_rxoutclk_out, gt3_rxoutclkfabric_out, gt3_gtrxreset_in, 
  gt3_gthrxp_in, gt3_rxresetdone_out, gt3_gttxreset_in, gt4_cpllfbclklost_out, 
  gt4_cplllock_out, gt4_cplllockdetclk_in, gt4_cpllreset_in, gt4_gtrefclk0_in, 
  gt4_gtrefclk1_in, gt4_drpclk_in, gt4_eyescanreset_in, gt4_rxuserrdy_in, 
  gt4_eyescandataerror_out, gt4_eyescantrigger_in, gt4_rxslide_in, gt4_dmonitorout_out, 
  gt4_rxusrclk_in, gt4_rxusrclk2_in, gt4_rxdata_out, gt4_gthrxn_in, gt4_rxmonitorout_out, 
  gt4_rxmonitorsel_in, gt4_rxoutclk_out, gt4_rxoutclkfabric_out, gt4_gtrxreset_in, 
  gt4_gthrxp_in, gt4_rxresetdone_out, gt4_gttxreset_in, gt5_cpllfbclklost_out, 
  gt5_cplllock_out, gt5_cplllockdetclk_in, gt5_cpllreset_in, gt5_gtrefclk0_in, 
  gt5_gtrefclk1_in, gt5_drpclk_in, gt5_eyescanreset_in, gt5_rxuserrdy_in, 
  gt5_eyescandataerror_out, gt5_eyescantrigger_in, gt5_rxslide_in, gt5_dmonitorout_out, 
  gt5_rxusrclk_in, gt5_rxusrclk2_in, gt5_rxdata_out, gt5_gthrxn_in, gt5_rxmonitorout_out, 
  gt5_rxmonitorsel_in, gt5_rxoutclk_out, gt5_rxoutclkfabric_out, gt5_gtrxreset_in, 
  gt5_gthrxp_in, gt5_rxresetdone_out, gt5_gttxreset_in, gt6_cpllfbclklost_out, 
  gt6_cplllock_out, gt6_cplllockdetclk_in, gt6_cpllreset_in, gt6_gtrefclk0_in, 
  gt6_gtrefclk1_in, gt6_drpclk_in, gt6_eyescanreset_in, gt6_rxuserrdy_in, 
  gt6_eyescandataerror_out, gt6_eyescantrigger_in, gt6_rxslide_in, gt6_dmonitorout_out, 
  gt6_rxusrclk_in, gt6_rxusrclk2_in, gt6_rxdata_out, gt6_gthrxn_in, gt6_rxmonitorout_out, 
  gt6_rxmonitorsel_in, gt6_rxoutclk_out, gt6_rxoutclkfabric_out, gt6_gtrxreset_in, 
  gt6_gthrxp_in, gt6_rxresetdone_out, gt6_gttxreset_in, gt7_cpllfbclklost_out, 
  gt7_cplllock_out, gt7_cplllockdetclk_in, gt7_cpllreset_in, gt7_gtrefclk0_in, 
  gt7_gtrefclk1_in, gt7_drpclk_in, gt7_eyescanreset_in, gt7_rxuserrdy_in, 
  gt7_eyescandataerror_out, gt7_eyescantrigger_in, gt7_rxslide_in, gt7_dmonitorout_out, 
  gt7_rxusrclk_in, gt7_rxusrclk2_in, gt7_rxdata_out, gt7_gthrxn_in, gt7_rxmonitorout_out, 
  gt7_rxmonitorsel_in, gt7_rxoutclk_out, gt7_rxoutclkfabric_out, gt7_gtrxreset_in, 
  gt7_gthrxp_in, gt7_rxresetdone_out, gt7_gttxreset_in, gt0_qplloutclk_in, 
  gt0_qplloutrefclk_in, gt1_qplloutclk_in, gt1_qplloutrefclk_in)
/* synthesis syn_black_box black_box_pad_pin="sysclk_in,soft_reset_rx_in,dont_reset_on_data_error_in,gt0_tx_fsm_reset_done_out,gt0_rx_fsm_reset_done_out,gt0_data_valid_in,gt1_tx_fsm_reset_done_out,gt1_rx_fsm_reset_done_out,gt1_data_valid_in,gt2_tx_fsm_reset_done_out,gt2_rx_fsm_reset_done_out,gt2_data_valid_in,gt3_tx_fsm_reset_done_out,gt3_rx_fsm_reset_done_out,gt3_data_valid_in,gt4_tx_fsm_reset_done_out,gt4_rx_fsm_reset_done_out,gt4_data_valid_in,gt5_tx_fsm_reset_done_out,gt5_rx_fsm_reset_done_out,gt5_data_valid_in,gt6_tx_fsm_reset_done_out,gt6_rx_fsm_reset_done_out,gt6_data_valid_in,gt7_tx_fsm_reset_done_out,gt7_rx_fsm_reset_done_out,gt7_data_valid_in,gt0_cpllfbclklost_out,gt0_cplllock_out,gt0_cplllockdetclk_in,gt0_cpllreset_in,gt0_gtrefclk0_in,gt0_gtrefclk1_in,gt0_drpclk_in,gt0_eyescanreset_in,gt0_rxuserrdy_in,gt0_eyescandataerror_out,gt0_eyescantrigger_in,gt0_rxslide_in,gt0_dmonitorout_out[14:0],gt0_rxusrclk_in,gt0_rxusrclk2_in,gt0_rxdata_out[31:0],gt0_gthrxn_in,gt0_rxmonitorout_out[6:0],gt0_rxmonitorsel_in[1:0],gt0_rxoutclk_out,gt0_rxoutclkfabric_out,gt0_gtrxreset_in,gt0_gthrxp_in,gt0_rxresetdone_out,gt0_gttxreset_in,gt1_cpllfbclklost_out,gt1_cplllock_out,gt1_cplllockdetclk_in,gt1_cpllreset_in,gt1_gtrefclk0_in,gt1_gtrefclk1_in,gt1_drpclk_in,gt1_eyescanreset_in,gt1_rxuserrdy_in,gt1_eyescandataerror_out,gt1_eyescantrigger_in,gt1_rxslide_in,gt1_dmonitorout_out[14:0],gt1_rxusrclk_in,gt1_rxusrclk2_in,gt1_rxdata_out[31:0],gt1_gthrxn_in,gt1_rxmonitorout_out[6:0],gt1_rxmonitorsel_in[1:0],gt1_rxoutclk_out,gt1_rxoutclkfabric_out,gt1_gtrxreset_in,gt1_gthrxp_in,gt1_rxresetdone_out,gt1_gttxreset_in,gt2_cpllfbclklost_out,gt2_cplllock_out,gt2_cplllockdetclk_in,gt2_cpllreset_in,gt2_gtrefclk0_in,gt2_gtrefclk1_in,gt2_drpclk_in,gt2_eyescanreset_in,gt2_rxuserrdy_in,gt2_eyescandataerror_out,gt2_eyescantrigger_in,gt2_rxslide_in,gt2_dmonitorout_out[14:0],gt2_rxusrclk_in,gt2_rxusrclk2_in,gt2_rxdata_out[31:0],gt2_gthrxn_in,gt2_rxmonitorout_out[6:0],gt2_rxmonitorsel_in[1:0],gt2_rxoutclk_out,gt2_rxoutclkfabric_out,gt2_gtrxreset_in,gt2_gthrxp_in,gt2_rxresetdone_out,gt2_gttxreset_in,gt3_cpllfbclklost_out,gt3_cplllock_out,gt3_cplllockdetclk_in,gt3_cpllreset_in,gt3_gtrefclk0_in,gt3_gtrefclk1_in,gt3_drpclk_in,gt3_eyescanreset_in,gt3_rxuserrdy_in,gt3_eyescandataerror_out,gt3_eyescantrigger_in,gt3_rxslide_in,gt3_dmonitorout_out[14:0],gt3_rxusrclk_in,gt3_rxusrclk2_in,gt3_rxdata_out[31:0],gt3_gthrxn_in,gt3_rxmonitorout_out[6:0],gt3_rxmonitorsel_in[1:0],gt3_rxoutclk_out,gt3_rxoutclkfabric_out,gt3_gtrxreset_in,gt3_gthrxp_in,gt3_rxresetdone_out,gt3_gttxreset_in,gt4_cpllfbclklost_out,gt4_cplllock_out,gt4_cplllockdetclk_in,gt4_cpllreset_in,gt4_gtrefclk0_in,gt4_gtrefclk1_in,gt4_drpclk_in,gt4_eyescanreset_in,gt4_rxuserrdy_in,gt4_eyescandataerror_out,gt4_eyescantrigger_in,gt4_rxslide_in,gt4_dmonitorout_out[14:0],gt4_rxusrclk_in,gt4_rxusrclk2_in,gt4_rxdata_out[31:0],gt4_gthrxn_in,gt4_rxmonitorout_out[6:0],gt4_rxmonitorsel_in[1:0],gt4_rxoutclk_out,gt4_rxoutclkfabric_out,gt4_gtrxreset_in,gt4_gthrxp_in,gt4_rxresetdone_out,gt4_gttxreset_in,gt5_cpllfbclklost_out,gt5_cplllock_out,gt5_cplllockdetclk_in,gt5_cpllreset_in,gt5_gtrefclk0_in,gt5_gtrefclk1_in,gt5_drpclk_in,gt5_eyescanreset_in,gt5_rxuserrdy_in,gt5_eyescandataerror_out,gt5_eyescantrigger_in,gt5_rxslide_in,gt5_dmonitorout_out[14:0],gt5_rxusrclk_in,gt5_rxusrclk2_in,gt5_rxdata_out[31:0],gt5_gthrxn_in,gt5_rxmonitorout_out[6:0],gt5_rxmonitorsel_in[1:0],gt5_rxoutclk_out,gt5_rxoutclkfabric_out,gt5_gtrxreset_in,gt5_gthrxp_in,gt5_rxresetdone_out,gt5_gttxreset_in,gt6_cpllfbclklost_out,gt6_cplllock_out,gt6_cplllockdetclk_in,gt6_cpllreset_in,gt6_gtrefclk0_in,gt6_gtrefclk1_in,gt6_drpclk_in,gt6_eyescanreset_in,gt6_rxuserrdy_in,gt6_eyescandataerror_out,gt6_eyescantrigger_in,gt6_rxslide_in,gt6_dmonitorout_out[14:0],gt6_rxusrclk_in,gt6_rxusrclk2_in,gt6_rxdata_out[31:0],gt6_gthrxn_in,gt6_rxmonitorout_out[6:0],gt6_rxmonitorsel_in[1:0],gt6_rxoutclk_out,gt6_rxoutclkfabric_out,gt6_gtrxreset_in,gt6_gthrxp_in,gt6_rxresetdone_out,gt6_gttxreset_in,gt7_cpllfbclklost_out,gt7_cplllock_out,gt7_cplllockdetclk_in,gt7_cpllreset_in,gt7_gtrefclk0_in,gt7_gtrefclk1_in,gt7_drpclk_in,gt7_eyescanreset_in,gt7_rxuserrdy_in,gt7_eyescandataerror_out,gt7_eyescantrigger_in,gt7_rxslide_in,gt7_dmonitorout_out[14:0],gt7_rxusrclk_in,gt7_rxusrclk2_in,gt7_rxdata_out[31:0],gt7_gthrxn_in,gt7_rxmonitorout_out[6:0],gt7_rxmonitorsel_in[1:0],gt7_rxoutclk_out,gt7_rxoutclkfabric_out,gt7_gtrxreset_in,gt7_gthrxp_in,gt7_rxresetdone_out,gt7_gttxreset_in,gt0_qplloutclk_in,gt0_qplloutrefclk_in,gt1_qplloutclk_in,gt1_qplloutrefclk_in" */;
  input sysclk_in;
  input soft_reset_rx_in;
  input dont_reset_on_data_error_in;
  output gt0_tx_fsm_reset_done_out;
  output gt0_rx_fsm_reset_done_out;
  input gt0_data_valid_in;
  output gt1_tx_fsm_reset_done_out;
  output gt1_rx_fsm_reset_done_out;
  input gt1_data_valid_in;
  output gt2_tx_fsm_reset_done_out;
  output gt2_rx_fsm_reset_done_out;
  input gt2_data_valid_in;
  output gt3_tx_fsm_reset_done_out;
  output gt3_rx_fsm_reset_done_out;
  input gt3_data_valid_in;
  output gt4_tx_fsm_reset_done_out;
  output gt4_rx_fsm_reset_done_out;
  input gt4_data_valid_in;
  output gt5_tx_fsm_reset_done_out;
  output gt5_rx_fsm_reset_done_out;
  input gt5_data_valid_in;
  output gt6_tx_fsm_reset_done_out;
  output gt6_rx_fsm_reset_done_out;
  input gt6_data_valid_in;
  output gt7_tx_fsm_reset_done_out;
  output gt7_rx_fsm_reset_done_out;
  input gt7_data_valid_in;
  output gt0_cpllfbclklost_out;
  output gt0_cplllock_out;
  input gt0_cplllockdetclk_in;
  input gt0_cpllreset_in;
  input gt0_gtrefclk0_in;
  input gt0_gtrefclk1_in;
  input gt0_drpclk_in;
  input gt0_eyescanreset_in;
  input gt0_rxuserrdy_in;
  output gt0_eyescandataerror_out;
  input gt0_eyescantrigger_in;
  input gt0_rxslide_in;
  output [14:0]gt0_dmonitorout_out;
  input gt0_rxusrclk_in;
  input gt0_rxusrclk2_in;
  output [31:0]gt0_rxdata_out;
  input gt0_gthrxn_in;
  output [6:0]gt0_rxmonitorout_out;
  input [1:0]gt0_rxmonitorsel_in;
  output gt0_rxoutclk_out;
  output gt0_rxoutclkfabric_out;
  input gt0_gtrxreset_in;
  input gt0_gthrxp_in;
  output gt0_rxresetdone_out;
  input gt0_gttxreset_in;
  output gt1_cpllfbclklost_out;
  output gt1_cplllock_out;
  input gt1_cplllockdetclk_in;
  input gt1_cpllreset_in;
  input gt1_gtrefclk0_in;
  input gt1_gtrefclk1_in;
  input gt1_drpclk_in;
  input gt1_eyescanreset_in;
  input gt1_rxuserrdy_in;
  output gt1_eyescandataerror_out;
  input gt1_eyescantrigger_in;
  input gt1_rxslide_in;
  output [14:0]gt1_dmonitorout_out;
  input gt1_rxusrclk_in;
  input gt1_rxusrclk2_in;
  output [31:0]gt1_rxdata_out;
  input gt1_gthrxn_in;
  output [6:0]gt1_rxmonitorout_out;
  input [1:0]gt1_rxmonitorsel_in;
  output gt1_rxoutclk_out;
  output gt1_rxoutclkfabric_out;
  input gt1_gtrxreset_in;
  input gt1_gthrxp_in;
  output gt1_rxresetdone_out;
  input gt1_gttxreset_in;
  output gt2_cpllfbclklost_out;
  output gt2_cplllock_out;
  input gt2_cplllockdetclk_in;
  input gt2_cpllreset_in;
  input gt2_gtrefclk0_in;
  input gt2_gtrefclk1_in;
  input gt2_drpclk_in;
  input gt2_eyescanreset_in;
  input gt2_rxuserrdy_in;
  output gt2_eyescandataerror_out;
  input gt2_eyescantrigger_in;
  input gt2_rxslide_in;
  output [14:0]gt2_dmonitorout_out;
  input gt2_rxusrclk_in;
  input gt2_rxusrclk2_in;
  output [31:0]gt2_rxdata_out;
  input gt2_gthrxn_in;
  output [6:0]gt2_rxmonitorout_out;
  input [1:0]gt2_rxmonitorsel_in;
  output gt2_rxoutclk_out;
  output gt2_rxoutclkfabric_out;
  input gt2_gtrxreset_in;
  input gt2_gthrxp_in;
  output gt2_rxresetdone_out;
  input gt2_gttxreset_in;
  output gt3_cpllfbclklost_out;
  output gt3_cplllock_out;
  input gt3_cplllockdetclk_in;
  input gt3_cpllreset_in;
  input gt3_gtrefclk0_in;
  input gt3_gtrefclk1_in;
  input gt3_drpclk_in;
  input gt3_eyescanreset_in;
  input gt3_rxuserrdy_in;
  output gt3_eyescandataerror_out;
  input gt3_eyescantrigger_in;
  input gt3_rxslide_in;
  output [14:0]gt3_dmonitorout_out;
  input gt3_rxusrclk_in;
  input gt3_rxusrclk2_in;
  output [31:0]gt3_rxdata_out;
  input gt3_gthrxn_in;
  output [6:0]gt3_rxmonitorout_out;
  input [1:0]gt3_rxmonitorsel_in;
  output gt3_rxoutclk_out;
  output gt3_rxoutclkfabric_out;
  input gt3_gtrxreset_in;
  input gt3_gthrxp_in;
  output gt3_rxresetdone_out;
  input gt3_gttxreset_in;
  output gt4_cpllfbclklost_out;
  output gt4_cplllock_out;
  input gt4_cplllockdetclk_in;
  input gt4_cpllreset_in;
  input gt4_gtrefclk0_in;
  input gt4_gtrefclk1_in;
  input gt4_drpclk_in;
  input gt4_eyescanreset_in;
  input gt4_rxuserrdy_in;
  output gt4_eyescandataerror_out;
  input gt4_eyescantrigger_in;
  input gt4_rxslide_in;
  output [14:0]gt4_dmonitorout_out;
  input gt4_rxusrclk_in;
  input gt4_rxusrclk2_in;
  output [31:0]gt4_rxdata_out;
  input gt4_gthrxn_in;
  output [6:0]gt4_rxmonitorout_out;
  input [1:0]gt4_rxmonitorsel_in;
  output gt4_rxoutclk_out;
  output gt4_rxoutclkfabric_out;
  input gt4_gtrxreset_in;
  input gt4_gthrxp_in;
  output gt4_rxresetdone_out;
  input gt4_gttxreset_in;
  output gt5_cpllfbclklost_out;
  output gt5_cplllock_out;
  input gt5_cplllockdetclk_in;
  input gt5_cpllreset_in;
  input gt5_gtrefclk0_in;
  input gt5_gtrefclk1_in;
  input gt5_drpclk_in;
  input gt5_eyescanreset_in;
  input gt5_rxuserrdy_in;
  output gt5_eyescandataerror_out;
  input gt5_eyescantrigger_in;
  input gt5_rxslide_in;
  output [14:0]gt5_dmonitorout_out;
  input gt5_rxusrclk_in;
  input gt5_rxusrclk2_in;
  output [31:0]gt5_rxdata_out;
  input gt5_gthrxn_in;
  output [6:0]gt5_rxmonitorout_out;
  input [1:0]gt5_rxmonitorsel_in;
  output gt5_rxoutclk_out;
  output gt5_rxoutclkfabric_out;
  input gt5_gtrxreset_in;
  input gt5_gthrxp_in;
  output gt5_rxresetdone_out;
  input gt5_gttxreset_in;
  output gt6_cpllfbclklost_out;
  output gt6_cplllock_out;
  input gt6_cplllockdetclk_in;
  input gt6_cpllreset_in;
  input gt6_gtrefclk0_in;
  input gt6_gtrefclk1_in;
  input gt6_drpclk_in;
  input gt6_eyescanreset_in;
  input gt6_rxuserrdy_in;
  output gt6_eyescandataerror_out;
  input gt6_eyescantrigger_in;
  input gt6_rxslide_in;
  output [14:0]gt6_dmonitorout_out;
  input gt6_rxusrclk_in;
  input gt6_rxusrclk2_in;
  output [31:0]gt6_rxdata_out;
  input gt6_gthrxn_in;
  output [6:0]gt6_rxmonitorout_out;
  input [1:0]gt6_rxmonitorsel_in;
  output gt6_rxoutclk_out;
  output gt6_rxoutclkfabric_out;
  input gt6_gtrxreset_in;
  input gt6_gthrxp_in;
  output gt6_rxresetdone_out;
  input gt6_gttxreset_in;
  output gt7_cpllfbclklost_out;
  output gt7_cplllock_out;
  input gt7_cplllockdetclk_in;
  input gt7_cpllreset_in;
  input gt7_gtrefclk0_in;
  input gt7_gtrefclk1_in;
  input gt7_drpclk_in;
  input gt7_eyescanreset_in;
  input gt7_rxuserrdy_in;
  output gt7_eyescandataerror_out;
  input gt7_eyescantrigger_in;
  input gt7_rxslide_in;
  output [14:0]gt7_dmonitorout_out;
  input gt7_rxusrclk_in;
  input gt7_rxusrclk2_in;
  output [31:0]gt7_rxdata_out;
  input gt7_gthrxn_in;
  output [6:0]gt7_rxmonitorout_out;
  input [1:0]gt7_rxmonitorsel_in;
  output gt7_rxoutclk_out;
  output gt7_rxoutclkfabric_out;
  input gt7_gtrxreset_in;
  input gt7_gthrxp_in;
  output gt7_rxresetdone_out;
  input gt7_gttxreset_in;
  input gt0_qplloutclk_in;
  input gt0_qplloutrefclk_in;
  input gt1_qplloutclk_in;
  input gt1_qplloutrefclk_in;
endmodule
