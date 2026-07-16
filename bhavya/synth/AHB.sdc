create_clock -name clk -period 10.0 [get_ports HCLK]

set_input_delay 2.0 -clock clk [all_inputs]
set_output_delay 2.0 -clock clk [all_outputs]

set_load 10.0
