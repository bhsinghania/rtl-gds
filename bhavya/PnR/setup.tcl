########################################################################
# Create/Open Design Library
########################################################################

create_lib \
    -technology /data/labs/RTL2GDSII_TESTCASE/ref/tech/milkyway/saed32nm_1p9m_mw.tf \
    -ref_libs {/data/labs/RTL2GDSII_TESTCASE/ref/lib/ndm/saed32rvt_c.ndm} \
    AHB_fc_lib

current_lib AHB_fc_lib

########################################################################
# Read Parasitic Technology (TLU+)
########################################################################

read_parasitic_tech \
    -tlup /data/labs/RTL2GDSII_TESTCASE/ref/tech/star_rcxt/saed32nm_1p9m_Cmax.tluplus \
    -layermap /data/labs/RTL2GDSII_TESTCASE/ref/tech/star_rcxt/saed32nm_tf_itf_tluplus.map \
    -name CMAX

read_parasitic_tech \
    -tlup /data/labs/RTL2GDSII_TESTCASE/ref/tech/star_rcxt/saed32nm_1p9m_Cmin.tluplus \
    -layermap /data/labs/RTL2GDSII_TESTCASE/ref/tech/star_rcxt/saed32nm_tf_itf_tluplus.map \
    -name CMIN


read_verilog ../synth/outputs/AHB_netlist.v -top AHB_top

link_design AHB_top

########################################################################
# Constraints
########################################################################

read_sdc ../synth/outputs/AHB_mapped.sdc


set_parasitic_parameters \
    -early_spec CMIN \
    -late_spec CMAX

########################################################################
# Sanity Checks
########################################################################

report_clocks
report_parasitic_parameters

check_design -checks pre_placement_stage 
