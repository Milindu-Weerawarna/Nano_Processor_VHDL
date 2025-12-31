vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xil_defaultlib

vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vcom -work xil_defaultlib -64 -93 \
"../../../../lab 5.srcs/sources_1/ip/FA_0/sources_1/new/HA.vhd" \
"../../../../lab 5.srcs/sources_1/ip/FA_0/sources_1/new/FA.vhd" \
"../../../../lab 5.srcs/sources_1/ip/FA_0/sim/FA_0.vhd" \


