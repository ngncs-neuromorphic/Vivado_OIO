vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib

vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xpm -64 -incr -mfcu -sv \
"/home/jkincaid/Xilinx/Vivado/2021.1/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/home/jkincaid/Xilinx/Vivado/2021.1/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -64 -93 \
"/home/jkincaid/Xilinx/Vivado/2021.1/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib -64 -incr -mfcu \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly_common_reset.v" \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/example_design/support/gtwizard_vc709_fmcpartial_optical_quadpll_txonly_clock_module.v" \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly_common.v" \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly_gt_usrclk_source.v" \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly_support.v" \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/example_design/gtwizard_vc709_fmcpartial_optical_quadpll_txonly_sync_pulse.v" \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/example_design/gtwizard_vc709_fmcpartial_optical_quadpll_txonly_tx_manual_phase_align.v" \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/example_design/gtwizard_vc709_fmcpartial_optical_quadpll_txonly_tx_startup_fsm.v" \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/example_design/gtwizard_vc709_fmcpartial_optical_quadpll_txonly_rx_startup_fsm.v" \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly_init.v" \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly_gt.v" \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly_multi_gt.v" \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/example_design/gtwizard_vc709_fmcpartial_optical_quadpll_txonly_sync_block.v" \
"../../../../VC709_OIO_1.gen/sources_1/ip/gtwizard_vc709_fmcpartial_optical_quadpll_txonly/gtwizard_vc709_fmcpartial_optical_quadpll_txonly.v" \

vlog -work xil_defaultlib \
"glbl.v"

