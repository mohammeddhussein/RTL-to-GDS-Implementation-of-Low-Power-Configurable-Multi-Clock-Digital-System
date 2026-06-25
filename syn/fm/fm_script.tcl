
###################################################################
########################### Variables #############################
###################################################################
set SSLIB "/home/IC/Projects/System/std_cells/scmetro_tsmc_cl013g_rvt_ss_1p08v_125c.db"
set TTLIB "/home/IC/Projects/System/std_cells/scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"
set FFLIB "/home/IC/Projects/System/std_cells/scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c.db"
set RTLREF "/home/IC/Projects/System/rtl"
###################################################################
############################ Guidance #############################
###################################################################

# Synopsys setup variable
set synopsys_auto_setup true

# Formality Setup File

set_svf "/home/IC/Projects/System/syn/SYS_TOP.svf"
#set_svf -off

###################################################################
###################### Reference Container ########################
###################################################################

# Read Reference Design Verilog Files
read_verilog -container Ref "/home/IC/Projects/System/rtl/ALU.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/ALU.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/ASYNC_FIFO.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/CLK_DIV.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/CLKDIV_MUX.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/CLK_GATE.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/data_sampling.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/DATA_SYNC.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/deserializer.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/edge_bit_counter.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/FIFO_DF_SYNC.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/FIFO_MEMORY.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/FIFO_RD.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/FIFO_WR.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/mux_4x1.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/parity_calc.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/parity_check.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/PULSE_GEN.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/RegFile.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/RST_SYNC.v"
read_sverilog -container Ref "/home/IC/Projects/System/rtl/RX_FSM.sv"
read_verilog -container Ref "/home/IC/Projects/System/rtl/serializer.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/start_check.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/stop_check.v"
read_sverilog -container Ref "/home/IC/Projects/System/rtl/SYS_CTRL.sv"
read_verilog -container Ref "/home/IC/Projects/System/rtl/SYS_TOP.v"
read_sverilog -container Ref "/home/IC/Projects/System/rtl/TX_FSM.sv"
read_verilog -container Ref "/home/IC/Projects/System/rtl/UART.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/UART_RX.v"
read_verilog -container Ref "/home/IC/Projects/System/rtl/UART_TX.v"


# Read Reference technology libraries
read_db -container Ref [list $SSLIB $TTLIB $FFLIB]

# set the top Reference Design 
set_reference_design SYS_TOP
set_top SYS_TOP

###################################################################
#################### Implementation Container #####################
###################################################################

# Read Implementation Design Files
read_verilog -container Imp -netlist "/home/IC/Projects/System/syn/SYS_TOP.v"

# Read Implementation technology libraries
read_db -container Imp [list $SSLIB $TTLIB $FFLIB]

# set the top Implementation Design
set_implementation_design SYS_TOP
set_top SYS_TOP

###################### Matching Compare points ####################

match

######################### Run Verification ########################

set successful [verify]
if {!$successful} {
diagnose
analyze_points -failing
}

########################### Reporting ############################# 
report_passing_points > "passing_points.rpt"
report_failing_points > "failing_points.rpt"
report_aborted_points > "aborted_points.rpt"
report_unverified_points > "unverified_points.rpt"


start_gui
