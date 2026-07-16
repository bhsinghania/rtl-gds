set search_path [list . /data/labs/RTL2GDSII_TESTCASE/ref/lib/stdcell_rvt/]
set target_library "saed32rvt_tt0p78vn40c.db"
set link_library "* $target_library"

# Load the original files
read_verilog ../PnR/outputs/AHB_top_signoff.v
current_design AHB_top
link
read_sdc ../PnR/outputs/AHB_top_signoff.sdc
read_parasitics -format SPEF ../PnR/outputs/AHB_top_signoff.spef.CMAX_125.spef

# Force the clock to propagate (fixes UITE-305)
set_propagated_clock [all_clocks]
update_timing

# Define the buffers PrimeTime is allowed to use
set my_buffers [list NBUFFX2_RVT NBUFFX4_RVT NBUFFX8_RVT]

# Generate fixes using the specified buffer list
fix_eco_drc -type max_capacitance -buffer_list $my_buffers
fix_eco_drc -type max_transition -buffer_list $my_buffers

# Write the physical changes to a script for ICC2
write_changes -format icc2 -output eco_fixes.tcl
exit
