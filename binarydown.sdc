
#========================================
# SDC for 4-bit Synchronous Down Counter
#========================================

# Clock definition
create_clock -name clk -period 10 [get_ports clk]

# Clock uncertainty
set_clock_uncertainty 0.2 [get_clocks clk]

# Clock transition
set_clock_transition 0.1 [get_clocks clk]

# Input delay (reset)
set_input_delay 2 -clock clk [get_ports reset]

# Input transition
set_input_transition 0.1 [get_ports reset]

# Output delay
set_output_delay 2 -clock clk \
[get_ports {count[0] count[1] count[2] count[3]}]

# Output load
set_load 0.05 \
[get_ports {count[0] count[1] count[2] count[3]}]

#========================================
# End of SDC
#========================================
