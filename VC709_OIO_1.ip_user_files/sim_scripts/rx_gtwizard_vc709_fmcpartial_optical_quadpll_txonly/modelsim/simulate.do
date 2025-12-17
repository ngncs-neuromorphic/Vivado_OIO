onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc" -L xpm -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -lib xil_defaultlib xil_defaultlib.rx_gtwizard_vc709_fmcpartial_optical_quadpll_txonly xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {rx_gtwizard_vc709_fmcpartial_optical_quadpll_txonly.udo}

run -all

quit -force
