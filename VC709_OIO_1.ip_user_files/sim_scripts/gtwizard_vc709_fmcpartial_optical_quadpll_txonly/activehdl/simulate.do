onbreak {quit -force}
onerror {quit -force}

asim +access +r +m+gtwizard_vc709_fmcpartial_optical_quadpll_txonly -L xpm -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.gtwizard_vc709_fmcpartial_optical_quadpll_txonly xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure

do {gtwizard_vc709_fmcpartial_optical_quadpll_txonly.udo}

run -all

endsim

quit -force
