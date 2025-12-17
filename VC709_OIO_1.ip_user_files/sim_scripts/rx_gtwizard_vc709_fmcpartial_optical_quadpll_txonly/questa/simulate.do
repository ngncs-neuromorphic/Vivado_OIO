onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib rx_gtwizard_vc709_fmcpartial_optical_quadpll_txonly_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {rx_gtwizard_vc709_fmcpartial_optical_quadpll_txonly.udo}

run -all

quit -force
