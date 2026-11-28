create_clock -name clk27 -period 37.037 -waveform {0 18.518} [get_ports {clk27}]
create_generated_clock -name clk_cpu -source [get_ports {clk27}] -divide_by 4 [get_nets {riscv_0/clock_div[1]}]