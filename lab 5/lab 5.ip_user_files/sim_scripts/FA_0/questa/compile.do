vlib questa_lib/work
vlib questa_lib/msim

vlib questa_lib/msim/xil_defaultlib

vmap xil_defaultlib questa_lib/msim/xil_defaultlib

vcom -work xil_defaultlib -64 -93 \
"../../../../lab 5.srcs/sources_1/ip/FA_0/sources_1/new/HA.vhd" \
"../../../../lab 5.srcs/sources_1/ip/FA_0/sources_1/new/FA.vhd" \
"../../../../lab 5.srcs/sources_1/ip/FA_0/sim/FA_0.vhd" \


