# Scope test, Boolean board (xc7s50csga324-1)
# Clock, switch and LED pins from the RealDigital Boolean master XDC.

set_property -dict {PACKAGE_PIN F14 IOSTANDARD LVCMOS33} [get_ports {clk}]
create_clock -period 10.000 -name clk [get_ports {clk}]

set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

# Test select
set_property -dict {PACKAGE_PIN V2 IOSTANDARD LVCMOS33} [get_ports {sw[0]}]
set_property -dict {PACKAGE_PIN U2 IOSTANDARD LVCMOS33} [get_ports {sw[1]}]
set_property -dict {PACKAGE_PIN U1 IOSTANDARD LVCMOS33} [get_ports {sw[2]}]

# LEDs: LD2..LD0 = test number, LD14 = FAIL, LD15 = PASS
set_property -dict {PACKAGE_PIN G1 IOSTANDARD LVCMOS33} [get_ports {led[0]}]
set_property -dict {PACKAGE_PIN G2 IOSTANDARD LVCMOS33} [get_ports {led[1]}]
set_property -dict {PACKAGE_PIN F1 IOSTANDARD LVCMOS33} [get_ports {led[2]}]
set_property -dict {PACKAGE_PIN F2 IOSTANDARD LVCMOS33} [get_ports {led[3]}]
set_property -dict {PACKAGE_PIN E1 IOSTANDARD LVCMOS33} [get_ports {led[4]}]
set_property -dict {PACKAGE_PIN E2 IOSTANDARD LVCMOS33} [get_ports {led[5]}]
set_property -dict {PACKAGE_PIN E3 IOSTANDARD LVCMOS33} [get_ports {led[6]}]
set_property -dict {PACKAGE_PIN E5 IOSTANDARD LVCMOS33} [get_ports {led[7]}]
set_property -dict {PACKAGE_PIN E6 IOSTANDARD LVCMOS33} [get_ports {led[8]}]
set_property -dict {PACKAGE_PIN C3 IOSTANDARD LVCMOS33} [get_ports {led[9]}]
set_property -dict {PACKAGE_PIN B2 IOSTANDARD LVCMOS33} [get_ports {led[10]}]
set_property -dict {PACKAGE_PIN A2 IOSTANDARD LVCMOS33} [get_ports {led[11]}]
set_property -dict {PACKAGE_PIN B3 IOSTANDARD LVCMOS33} [get_ports {led[12]}]
set_property -dict {PACKAGE_PIN A3 IOSTANDARD LVCMOS33} [get_ports {led[13]}]
set_property -dict {PACKAGE_PIN B4 IOSTANDARD LVCMOS33} [get_ports {led[14]}]
set_property -dict {PACKAGE_PIN A4 IOSTANDARD LVCMOS33} [get_ports {led[15]}]

# PMOD A: all 8 signal pins carry the output under test
set_property -dict {PACKAGE_PIN B13 IOSTANDARD LVCMOS33} [get_ports {ja[0]}]  ;# JA1_P
set_property -dict {PACKAGE_PIN A13 IOSTANDARD LVCMOS33} [get_ports {ja[1]}]  ;# JA1_N
set_property -dict {PACKAGE_PIN B14 IOSTANDARD LVCMOS33} [get_ports {ja[2]}]  ;# JA2_P
set_property -dict {PACKAGE_PIN A14 IOSTANDARD LVCMOS33} [get_ports {ja[3]}]  ;# JA2_N
set_property -dict {PACKAGE_PIN E12 IOSTANDARD LVCMOS33} [get_ports {ja[4]}]  ;# JA3_P
set_property -dict {PACKAGE_PIN D12 IOSTANDARD LVCMOS33} [get_ports {ja[5]}]  ;# JA3_N
set_property -dict {PACKAGE_PIN C13 IOSTANDARD LVCMOS33} [get_ports {ja[6]}]  ;# JA4_P
set_property -dict {PACKAGE_PIN C14 IOSTANDARD LVCMOS33} [get_ports {ja[7]}]  ;# JA4_N

# PMOD B: all 8 signal pins carry the toggled input
set_property -dict {PACKAGE_PIN B15 IOSTANDARD LVCMOS33} [get_ports {jb[0]}]  ;# JB1_P
set_property -dict {PACKAGE_PIN A15 IOSTANDARD LVCMOS33} [get_ports {jb[1]}]  ;# JB1_N
set_property -dict {PACKAGE_PIN B17 IOSTANDARD LVCMOS33} [get_ports {jb[2]}]  ;# JB2_P
set_property -dict {PACKAGE_PIN A17 IOSTANDARD LVCMOS33} [get_ports {jb[3]}]  ;# JB2_N
set_property -dict {PACKAGE_PIN B16 IOSTANDARD LVCMOS33} [get_ports {jb[4]}]  ;# JB3_P
set_property -dict {PACKAGE_PIN A16 IOSTANDARD LVCMOS33} [get_ports {jb[5]}]  ;# JB3_N
set_property -dict {PACKAGE_PIN C17 IOSTANDARD LVCMOS33} [get_ports {jb[6]}]  ;# JB4_P
set_property -dict {PACKAGE_PIN B18 IOSTANDARD LVCMOS33} [get_ports {jb[7]}]  ;# JB4_N
