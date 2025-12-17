onbreak {quit -force}
onerror {quit -force}

asim +access +r +m+lane_monitor -L xpm -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.lane_monitor xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure

do {lane_monitor.udo}

run -all

endsim

quit -force
