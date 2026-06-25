
########################### Define Top Module ############################
                                                   
set top_module SYS_TOP

##################### Define Working Library Directory ######################
                                                   
define_design_lib work -path ./work


############################ Formality setup file ############################

set_svf SYS_TOP_dft.svf


################## Design Compiler Library Files #setup ######################

lappend search_path /home/IC/Projects/System/std_cells
lappend search_path /home/IC/Projects/System/rtl

set SSLIB "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c.db"
set TTLIB "scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"
set FFLIB "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c.db"

## Standard Cell libraries 
set target_library [list $SSLIB $TTLIB $FFLIB]

## Standard Cell & Hard Macros libraries 
set link_library [list * $SSLIB $TTLIB $FFLIB]  

#echo "###############################################"
#echo "############# Reading RTL Files  ##############"
#echo "###############################################"

set file_format_v  verilog
set file_format_sv sverilog

#SYS_TOP Files
analyze -format $file_format_v ALU.v
analyze -format $file_format_v ASYNC_FIFO.v
analyze -format $file_format_v CLK_DIV.v
analyze -format $file_format_v CLKDIV_MUX.v
analyze -format $file_format_v CLK_GATE.v
analyze -format $file_format_v data_sampling.v
analyze -format $file_format_v DATA_SYNC.v
analyze -format $file_format_v deserializer.v
analyze -format $file_format_v edge_bit_counter.v
analyze -format $file_format_v FIFO_DF_SYNC.v
analyze -format $file_format_v FIFO_MEMORY.v
analyze -format $file_format_v FIFO_RD.v
analyze -format $file_format_v FIFO_WR.v
analyze -format $file_format_v mux_4x1.v
analyze -format $file_format_v parity_calc.v
analyze -format $file_format_v parity_check.v
analyze -format $file_format_v PULSE_GEN.v
analyze -format $file_format_v RegFile.v
analyze -format $file_format_v RST_SYNC.v
analyze -format $file_format_sv RX_FSM.sv
analyze -format $file_format_v serializer.v
analyze -format $file_format_v start_check.v
analyze -format $file_format_v stop_check.v
analyze -format $file_format_sv SYS_CTRL.sv
analyze -format $file_format_v SYS_TOP_dft.v
analyze -format $file_format_sv TX_FSM.sv
analyze -format $file_format_v UART.v
analyze -format $file_format_v UART_RX.v
analyze -format $file_format_v UART_TX.v
analyze -format $file_format_v mux_2x1.v

elaborate $top_module

###################### Defining toplevel ###################################

current_design $top_module

#################### Liniking All The Design Parts #########################
puts "###############################################"
puts "######## Liniking All The Design Parts ########"
puts "###############################################"

link 

#################### Liniking All The Design Parts #########################
puts "###############################################"
puts "######## checking design consistency ##########"
puts "###############################################"

check_design

############################### Path groups ################################
puts "###############################################"
puts "################ Path groups ##################"
puts "###############################################"

group_path -name INREG -from [all_inputs]
group_path -name REGOUT -to [all_outputs]
group_path -name INOUT -from [all_inputs] -to [all_outputs]

#################### Define Design Constraints #########################
puts "###############################################"
puts "############ Design Constraints #### ##########"
puts "###############################################"

source -echo ./cons.tcl

######################## Architecture Scan Chains ######################
puts "###############################################"
puts "########### Configure Scan Chains #############"
puts "###############################################"
set_scan_configuration -clock_mixing no_mix -style multiplexed_flip_flop -replace true -max_length 100 


###################### Mapping and optimization ########################
puts "###############################################"
puts "########## Mapping & Optimization #############"
puts "###############################################"

#compile -map_effort high
compile -scan

########################## Close Formality File #############################

set_svf -off


################################################################### 
# Setting Test Timing Variables
################################################################### 

# Preclock Measure Protocol (default protocol)
set test_default_period 100
set test_default_delay 0
set test_default_bidir_delay 0
set test_default_strobe 20
set test_default_strobe_width 0

############################ Define DFT Signals #############################

set_dft_signal -type ScanClock   -port       [get_port scan_clk]  -active_state 1 -view existing_dft -timing {30 60}
set_dft_signal -type Reset       -port       [get_port scan_rst]  -active_state 0 -view existing_dft
set_dft_signal -type Constant    -port       [get_port test_mode] -active_state 1 -view existing_dft
set_dft_signal -type ScanDataIn  -port       [get_port SI]        -active_state 1 -view spec
set_dft_signal -type ScanEnable  -port       [get_port SE]        -active_state 1 -view spec -usage scan
set_dft_signal -type ScanDataOut -port       [get_port SO]        -active_state 1 -view spec

########################### Create Test Protocol ############################

create_test_protocol

# Pre-DFT Design Rule Checking

dft_drc -verbose

# Preview DFT

preview_dft -show scan_summary

# Insert DFT

insert_dft

# Optimize Post DFT Insertion

compile -scan -incremental

# DRC Post DFT

dft_drc -verbose -coverage_estimate > coverage.rpt

#############################################################################
# Write out Design after initial compile
#############################################################################

write_file -format verilog -hierarchy -output SYS_TOP_dft.v
write_file -format ddc -hierarchy -output SYS_TOP_dft.ddc
write_sdc  -nosplit SYS_TOP_dft.sdc
write_sdf           SYS_TOP_dft.sdf

################# reporting #######################

report_area -hierarchy > area_dft.rpt
report_power -hierarchy > power_dft.rpt
report_timing -max_paths 100 -delay_type min > hold_dft.rpt
report_timing -max_paths 100 -delay_type max > setup_dft.rpt
report_clock -attributes > clocks_dft.rpt
report_constraint -all_violators > constraints_dft.rpt
report_port > ports.rpt

################# starting graphical user interface #######################

#gui_start
