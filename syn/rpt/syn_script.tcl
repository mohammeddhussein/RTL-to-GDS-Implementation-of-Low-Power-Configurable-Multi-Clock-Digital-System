
########################### Define Top Module ############################
                                                   
set top_module SYS_TOP

##################### Define Working Library Directory ######################
                                                   
define_design_lib work -path ./work

############################ Formality setup file ############################

set_svf SYS_TOP.svf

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
analyze -format $file_format_v SYS_TOP.v
analyze -format $file_format_sv TX_FSM.sv
analyze -format $file_format_v UART.v
analyze -format $file_format_v UART_RX.v
analyze -format $file_format_v UART_TX.v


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

###################### Mapping and optimization ########################
puts "###############################################"
puts "########## Mapping & Optimization #############"
puts "###############################################"

compile -map_effort high

########################## Close Formality File #############################

set_svf -off

#############################################################################
# Write out Design after initial compile
#############################################################################

write_file -format verilog -hierarchy -output SYS_TOP.v
write_file -format ddc -hierarchy -output     SYS_TOP.ddc
write_sdc  -nosplit 			      SYS_TOP.sdc
write_sdf           			      SYS_TOP.sdf

################# reporting #######################

report_area -hierarchy > area.rpt
report_power -hierarchy > power.rpt
report_timing -max_paths 100 -delay_type min > hold.rpt
report_timing -max_paths 100 -delay_type max > setup.rpt
report_clock -attributes > clocks.rpt
report_constraint -all_violators > constraints.rpt

################# starting graphical user interface #######################

#gui_start
