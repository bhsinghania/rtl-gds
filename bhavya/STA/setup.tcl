# ==========================================================================
# PrimeTime STA Setup Script for AHB_top
# ==========================================================================

# 1. Set the Search Path and Link Libraries
# Pointing to the SAED32nm RVT standard cell library database
set search_path [list . /data/labs/RTL2GDSII_TESTCASE/ref/lib/stdcell_rvt/]
set target_library "saed32rvt_tt0p78vn40c.db"
set link_library "* $target_library"

# 2. Read the exported Signoff Netlist
puts "Reading Netlist..."
read_verilog ../PnR/outputs/AHB_top_signoff.v

# 3. Specify the top-level design and Link it to the libraries
current_design AHB_top
link

# 4. Read the updated Constraints (SDC) from ICC2
puts "Reading SDC Constraints..."
read_sdc ../PnR/outputs/AHB_top_signoff.sdc

# 5. Read the Parasitics (SPEF) 
# We use the CMAX file for evaluating Setup (max delay) timing
puts "Reading Parasitics..."
read_parasitics -format SPEF ../PnR/outputs/AHB_top_signoff.spef.CMAX_125.spef

# 6. Update the timing graph with the new parasitic data
update_timing

# 7. Generate Timing Reports and save them to the outputs folder
puts "Generating Timing Reports..."

# Check Setup Timing (Worst Case)
report_timing -delay_type max -max_paths 10 > outputs/signoff_setup_timing.rpt

# Check Hold Timing (Best Case)
report_timing -delay_type min -max_paths 10 > outputs/signoff_hold_timing.rpt

# General QoR/Violation summaries
report_qor > outputs/signoff_qor.rpt
report_constraint -all_violators > outputs/signoff_violators.rpt

puts "=========================================================================="
puts "PrimeTime STA Complete. Check the 'outputs' directory for your reports."
puts "=========================================================================="

# Exit PrimeTime
exit
