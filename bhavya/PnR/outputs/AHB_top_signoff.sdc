################################################################################
#
# Design name:  AHB_top
#
# Created by icc2 write_sdc on Mon Jul  6 06:04:59 2026
#
################################################################################

set sdc_version 2.1
set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA

################################################################################
#
# Units
# time_unit               : 1e-09
# resistance_unit         : 1000000
# capacitive_load_unit    : 1e-15
# voltage_unit            : 1
# current_unit            : 1e-06
# power_unit              : 1e-12
################################################################################


# Mode: default
# Corner: default
# Scenario: default

# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 43
create_clock -name clk -period 10 -waveform {0 5} [get_ports {HCLK}]
set_propagated_clock [get_clocks {clk}]
set_load -pin_load 10 [get_ports {HRDATA[31]}]
set_load -pin_load 10 [get_ports {HRDATA[30]}]
set_load -pin_load 10 [get_ports {HRDATA[29]}]
set_load -pin_load 10 [get_ports {HRDATA[28]}]
set_load -pin_load 10 [get_ports {HRDATA[27]}]
set_load -pin_load 10 [get_ports {HRDATA[26]}]
set_load -pin_load 10 [get_ports {HRDATA[25]}]
set_load -pin_load 10 [get_ports {HRDATA[24]}]
set_load -pin_load 10 [get_ports {HRDATA[23]}]
set_load -pin_load 10 [get_ports {HRDATA[22]}]
set_load -pin_load 10 [get_ports {HRDATA[21]}]
set_load -pin_load 10 [get_ports {HRDATA[20]}]
set_load -pin_load 10 [get_ports {HRDATA[19]}]
set_load -pin_load 10 [get_ports {HRDATA[18]}]
set_load -pin_load 10 [get_ports {HRDATA[17]}]
set_load -pin_load 10 [get_ports {HRDATA[16]}]
set_load -pin_load 10 [get_ports {HRDATA[15]}]
set_load -pin_load 10 [get_ports {HRDATA[14]}]
set_load -pin_load 10 [get_ports {HRDATA[13]}]
set_load -pin_load 10 [get_ports {HRDATA[12]}]
set_load -pin_load 10 [get_ports {HRDATA[11]}]
set_load -pin_load 10 [get_ports {HRDATA[10]}]
set_load -pin_load 10 [get_ports {HRDATA[9]}]
set_load -pin_load 10 [get_ports {HRDATA[8]}]
set_load -pin_load 10 [get_ports {HRDATA[7]}]
set_load -pin_load 10 [get_ports {HRDATA[6]}]
set_load -pin_load 10 [get_ports {HRDATA[5]}]
set_load -pin_load 10 [get_ports {HRDATA[4]}]
set_load -pin_load 10 [get_ports {HRDATA[3]}]
set_load -pin_load 10 [get_ports {HRDATA[2]}]
set_load -pin_load 10 [get_ports {HRDATA[1]}]
set_load -pin_load 10 [get_ports {HRDATA[0]}]
set_load -pin_load 10 [get_ports {HREADYOUT}]
set_load -pin_load 10 [get_ports {HRESP}]
# Warning: Libcell power domain derates are skipped!

# Set latency for io paths.
# -origin useful_skew
set_clock_latency -min 0.0782204 [get_clocks {clk}]
# -origin useful_skew
set_clock_latency -max 0.097189 [get_clocks {clk}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {HCLK}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 44
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HRESET}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 45
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HSEL}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 46
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWRITE}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 47
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[31]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 48
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[30]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 49
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[29]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 50
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[28]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 51
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[27]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 52
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[26]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 53
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[25]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 54
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[24]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 55
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[23]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 56
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[22]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 57
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[21]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 58
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[20]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 59
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[19]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 60
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[18]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 61
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[17]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 62
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[16]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 63
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[15]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 64
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[14]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 65
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[13]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 66
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[12]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 67
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[11]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 68
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[10]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 69
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[9]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 70
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[8]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 71
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[7]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 72
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[6]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 73
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[5]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 74
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[4]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 75
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[3]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 76
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[2]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 77
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[1]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 78
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HWDATA[0]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 79
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[31]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 80
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[30]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 81
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[29]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 82
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[28]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 83
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[27]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 84
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[26]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 85
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[25]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 86
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[24]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 87
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[23]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 88
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[22]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 89
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[21]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 90
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[20]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 91
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[19]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 92
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[18]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 93
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[17]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 94
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[16]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 95
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[15]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 96
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[14]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 97
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[13]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 98
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[12]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 99
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[11]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 100
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[10]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 101
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[9]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 102
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[8]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 103
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[7]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 104
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[6]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 105
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[5]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 106
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[4]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 107
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[3]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 108
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[2]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 109
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[1]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 110
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HADDR[0]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 111
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HSIZE[1]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 112
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HSIZE[0]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 113
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HBURST[2]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 114
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HBURST[1]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 115
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HBURST[0]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 116
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HTRANS[1]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 117
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {HTRANS[0]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 118
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[31]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 119
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[30]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 120
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[29]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 121
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[28]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 122
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[27]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 123
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[26]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 124
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[25]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 125
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[24]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 126
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[23]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 127
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[22]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 128
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[21]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 129
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[20]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 130
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[19]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 131
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[18]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 132
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[17]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 133
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[16]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 134
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[15]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 135
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[14]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 136
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[13]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 137
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[12]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 138
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[11]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 139
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[10]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 140
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[9]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 141
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[8]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 142
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[7]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 143
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[6]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 144
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[5]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 145
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[4]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 146
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[3]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 147
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[2]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 148
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[1]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 149
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRDATA[0]}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 150
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HREADYOUT}]
# /ve/ws_home/ws_bhavya_1/bhavya/synth/outputs/AHB_mapped.sdc, line 151
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {HRESP}]
