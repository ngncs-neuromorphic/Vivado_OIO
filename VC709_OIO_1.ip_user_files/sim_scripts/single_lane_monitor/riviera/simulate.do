onbreak {quit -force}
onerror {quit -force}

asim +access +r +m+single_lane_monitor -L xpm -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.single_lane_monitor xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure

do {single_lane_monitor.udo}

run -all

endsim

quit -force
