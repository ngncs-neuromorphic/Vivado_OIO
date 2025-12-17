onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib lane_monitor_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {lane_monitor.udo}

run -all

quit -force
