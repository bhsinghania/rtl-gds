set target_library "/data/labs/RTL2GDSII_TESTCASE/ref/lib/stdcell_rvt/saed32rvt_tt0p78vn40c.db"

set link_library "* $target_library"

read_verilog "../AHB.v"

current_design AHB_top

link

check_design

create_clock -name clk -period 10.0 [get_ports HCLK]
set_input_delay 2.0 -clock clk [remove_from_collection [all_inputs] [get_ports HCLK]]
set_output_delay 2.0 -clock clk [all_outputs]
set_load 10.0 [all_outputs]



compile_ultra

report_timing > reports/timing.rpt
report_area   > reports/area.rpt
report_power  > reports/power.rpt
report_qor    > reports/qor.rpt

set_fix_multiple_port_nets -all -buffer_constants [get_designs *]
change_names -rules verilog -hierarchy

write -format verilog -hierarchy -output outputs/AHB_netlist.v
write_sdc outputs/AHB_mapped.sdc

