set search_path [list . /data/labs/RTL2GDSII_TESTCASE/ref/lib/stdcell_rvt/]
set target_library "saed32rvt_tt0p78vn40c.db"
set link_library "* $target_library"

# Load the ECO-clean files
read_verilog outputs/AHB_top_eco_signoff.v
current_design AHB_top
link

# The SDC constraints remain unchanged from the original PnR run
read_sdc ../PnR/outputs/AHB_top_signoff.sdc

# Load the new, clean parasitics
read_parasitics -format SPEF outputs/AHB_top_eco_signoff.spef.CMAX_125.spef

set_propagated_clock [all_clocks]
update_timing

# Generate the official golden reports
report_timing -delay_type max -max_paths 10 > outputs/golden_setup_timing.rpt
report_timing -delay_type min -max_paths 10 > outputs/golden_hold_timing.rpt
report_qor > outputs/golden_qor.rpt
report_constraint -all_violators > outputs/golden_violators.rpt

exit
