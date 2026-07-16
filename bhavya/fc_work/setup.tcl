# 1. Create the library
create_lib -technology /data/labs/RTL2GDSII_TESTCASE/ref/tech/milkyway/saed32nm_1p9m_mw.tf \
           -ref_libs {/data/labs/RTL2GDSII_TESTCASE/ref/lib/ndm/saed32rvt_c.ndm} \
           AHB_fc_lib

# 2. Read your design
read_verilog ../synth/outputs/AHB_netlist.v -top AHB_top
read_sdc ../synth/outputs/AHB_mapped.sdc

# 3. Correct FC syntax for TLU+
# FC uses this to map the technology to the parasitic models
set_parasitic_parameters -early_spec /data/labs/RTL2GDSII_TESTCASE/ref/tech/star_rcxt/saed32nm_1p9m_Cmin.tluplus \
                         -late_spec /data/labs/RTL2GDSII_TESTCASE/ref/tech/star_rcxt/saed32nm_1p9m_Cmax.tluplus \
                         -tech_map /data/labs/RTL2GDSII_TESTCASE/ref/tech/star_rcxt/saed32nm_tf_itf_tluplus.map

# 4. Link
link_design AHB_top
