## Clock
set_property PACKAGE_PIN W5 [get_ports clk]

set_property IOSTANDARD LVCMOS33 [get_ports clk]


## Reset button

set_property PACKAGE_PIN U18 [get_ports reset]

set_property IOSTANDARD LVCMOS33 [get_ports reset]



## LEDs

set_property PACKAGE_PIN U16 [get_ports NS_RED]
set_property IOSTANDARD LVCMOS33 [get_ports NS_RED]


set_property PACKAGE_PIN E19 [get_ports NS_YELLOW]
set_property IOSTANDARD LVCMOS33 [get_ports NS_YELLOW]


set_property PACKAGE_PIN U19 [get_ports NS_GREEN]
set_property IOSTANDARD LVCMOS33 [get_ports NS_GREEN]



set_property PACKAGE_PIN V19 [get_ports EW_RED]
set_property IOSTANDARD LVCMOS33 [get_ports EW_RED]


set_property PACKAGE_PIN W18 [get_ports EW_YELLOW]
set_property IOSTANDARD LVCMOS33 [get_ports EW_YELLOW]


set_property PACKAGE_PIN U15 [get_ports EW_GREEN]
set_property IOSTANDARD LVCMOS33 [get_ports EW_GREEN]