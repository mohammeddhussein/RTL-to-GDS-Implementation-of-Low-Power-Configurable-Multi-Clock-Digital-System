
# Constraints
# ----------------------------------------------------------------------------
#
# 1. Master Clock Definitions
#
# 2. Generated Clock Definitions
#
# 3. Clock Uncertainties
#
# 4. Clock Latencies 
#
# 5. Clock Relationships
#
# 6. set input/output delay on ports
#
# 7. Driving cells
#
# 8. Output load

####################################################################################
           #########################################################
                  #### Section 1 : Clock Definition ####
           #########################################################
#################################################################################### 
# 1. Master Clock Definitions 
# 2. Generated Clock Definitions
# 3. Clock Latencies
# 4. Clock Uncertainties
# 4. Clock Transitions
####################################################################################

# FUNCTIONAL CLOCKS
set REF_CLK_NAME   REF_CLK
set UART_CLK_NAME  UART_CLK
set UART_CLK_PER   271.267
set TX_CLK_PER     8680.56
set REF_CLK_PER    20
set CLK_SETUP_SKEW 0.2
set CLK_HOLD_SKEW  0.1
set CLK_LAT        0				
set CLK_RISE       0.05
set CLK_FALL       0.05

#DFT CLOCK
set SCAN_CLK_NAME SCAN_CLK
set SCAN_CLK_PER  100

create_clock -name $SCAN_CLK_NAME -period $SCAN_CLK_PER -waveform "0 [expr $SCAN_CLK_PER/2]" [get_ports scan_clk]

#REFERENCE CLOCK
create_clock -name $REF_CLK_NAME -period $REF_CLK_PER -waveform "0 [expr $REF_CLK_PER/2]" [get_ports  $REF_CLK_NAME]

set_clock_uncertainty            -setup    $CLK_SETUP_SKEW                        	  [get_clocks $REF_CLK_NAME]
set_clock_uncertainty            -hold     $CLK_HOLD_SKEW                         	  [get_clocks $REF_CLK_NAME]

set_clock_transition             -rise     $CLK_RISE                              	  [get_clocks $REF_CLK_NAME]
set_clock_transition             -fall     $CLK_FALL                              	  [get_clocks $REF_CLK_NAME]

set_dont_touch_network 					                      		  [get_clocks $REF_CLK_NAME]

#UART CLOCK
create_clock -name $UART_CLK_NAME -period $UART_CLK_PER -waveform "0 [expr $UART_CLK_PER/2]" [get_ports  $UART_CLK_NAME]

set_clock_uncertainty            -setup    $CLK_SETUP_SKEW                        	     [get_clocks $UART_CLK_NAME]
set_clock_uncertainty            -hold     $CLK_HOLD_SKEW                         	     [get_clocks $UART_CLK_NAME]

set_clock_transition             -rise     $CLK_RISE                              	     [get_clocks $UART_CLK_NAME]
set_clock_transition             -fall     $CLK_FALL                              	     [get_clocks $UART_CLK_NAME]

set_dont_touch_network 					                      		     [get_clocks $UART_CLK_NAME]

#GENERATED CLOCKS
create_generated_clock -master_clock $REF_CLK_NAME  -source $REF_CLK_NAME  -name "ALU_CLK" [get_pins u_CLK_GATE/GATED_CLK] \
-divide_by 1

create_generated_clock -master_clock $UART_CLK_NAME -source $UART_CLK_NAME -name "RX_CLK" [get_pins \
 									u_RX_CLK_DIV/o_div_clk] -divide_by 1

create_generated_clock -master_clock $UART_CLK_NAME -source $UART_CLK_NAME -name "TX_CLK" [get_pins \
								        u_TX_CLK_DIV/o_div_clk] -divide_by 32

set_clock_uncertainty -setup $CLK_SETUP_SKEW [get_clocks {ALU_CLK RX_CLK TX_CLK}]
set_clock_uncertainty -hold $CLK_HOLD_SKEW  [get_clocks {ALU_CLK RX_CLK TX_CLK}]

set_clock_transition  -rise $CLK_SETUP_SKEW [get_clocks {ALU_CLK RX_CLK TX_CLK}]
set_clock_transition  -fall $CLK_SETUP_SKEW [get_clocks {ALU_CLK RX_CLK TX_CLK}]

set_dont_touch_network  [get_clocks {ALU_CLK RX_CLK TX_CLK}]

####################################################################################
           #########################################################
                  #### Section 2 : Clocks Relationships ####
           #########################################################
####################################################################################

set_clock_groups -asynchronous -group [get_clocks {TX_CLK RX_CLK UART_CLK}] -group [get_clocks {ALU_CLK REF_CLK}] \
-group [get_clocks {SCAN_CLK}]

####################################################################################
           #########################################################
             #### Section 3 : set input/output delay on ports ####
           #########################################################
####################################################################################

#FUNCTIONAL
set in_delay  [expr 0.2*$UART_CLK_PER]
set out_delay [expr 0.2*$UART_CLK_PER]
set out_load 0.1

#DFT
set scan_in_delay  [expr 0.2*$SCAN_CLK_PER]
set scan_out_delay [expr 0.2*$SCAN_CLK_PER]

#Constrain Input Paths

set_input_delay $in_delay   -clock $UART_CLK_NAME [get_ports UART_RX_IN]

#Constrain Output Paths

set_output_delay [expr $out_delay*32] -clock "TX_CLK" [get_ports UART_TX_O]
set_output_delay $out_delay -clock $UART_CLK_NAME [get_ports parity_error]
set_output_delay $out_delay -clock $UART_CLK_NAME [get_ports framing_error]

#DFT
set scan_in_delay [expr 0.2*$SCAN_CLK_PER]
set scan_out_delay [expr 0.2*$SCAN_CLK_PER]

set_input_delay $scan_in_delay -clock $SCAN_CLK_NAME [get_ports SI]
set_input_delay $scan_in_delay -clock $SCAN_CLK_NAME [get_ports SE]
set_input_delay $scan_in_delay -clock $SCAN_CLK_NAME [get_ports test_mode]

set_output_delay $scan_out_delay -clock $SCAN_CLK_NAME [get_ports SO]

####################################################################################
           #########################################################
                  #### Section 4 : Driving cells ####
           #########################################################
####################################################################################

set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M -pin Y [get_port UART_RX_IN]
set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M -pin Y [get_port SI]
set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M -pin Y [get_port SE]
set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M -pin Y [get_port test_mode]

####################################################################################
           #########################################################
                  #### Section 5 : Output load ####
           #########################################################
####################################################################################

set_load $out_load [get_port UART_TX_O]
set_load $out_load [get_port parity_error]
set_load $out_load [get_port framing_error]

set_load $out_load [get_port SO]

####################################################################################
           #########################################################
                 #### Section 6 : Operating Condition ####
           #########################################################
####################################################################################

# Define the Worst Library for Max(#setup) analysis
# Define the Best Library for Min(hold) analysis

set_operating_conditions -min_library "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c" \
                         -min "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c" \
			 -max_library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" \
			 -max "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c"

####################################################################################
           #########################################################
                  #### Section 7 : wireload Model ####
           #########################################################
####################################################################################

#set_wire_load_model -name tsmc13_wl30 -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c

####################################################################################
           #########################################################
                  #### Section 8 : multicycle path ####
           #########################################################
####################################################################################

