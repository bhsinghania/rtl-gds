# pt_final_check.tcl
set search_path [list . /data/labs/RTL2GDSII_TESTCASE/ref/lib/stdcell_rvt/]
set target_library "saed32rvt_tt0p78vn40c.db"
set link_library "* $target_library"

# Read the newly generated ECO files
read_verilog AHB_top_eco_signoff.v
current_design AHB_top
link
read_sdc ../PnR/outputs/AHB_top_signoff.sdc
read_parasitics -format SPEF AHB_top_eco_signoff.spef.CMAX_125.spef

set_propagated_clock [all_clocks]
update_timing

# Generate final reports
report_qor
report_constraint -all_violators
exit
