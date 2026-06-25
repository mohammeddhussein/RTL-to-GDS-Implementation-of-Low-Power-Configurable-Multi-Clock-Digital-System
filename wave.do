onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group {TB SIGNALS} /SYS_TOP_TB/RST_N
add wave -noupdate -expand -group {TB SIGNALS} /SYS_TOP_TB/UART_CLK
add wave -noupdate -expand -group {TB SIGNALS} /SYS_TOP_TB/REF_CLK
add wave -noupdate -expand -group {TB SIGNALS} /SYS_TOP_TB/UART_RX_IN
add wave -noupdate -expand -group {TB SIGNALS} -color Yellow -itemcolor Yellow /SYS_TOP_TB/UART_TX_O
add wave -noupdate -expand -group {TB SIGNALS} /SYS_TOP_TB/parity_error
add wave -noupdate -expand -group {TB SIGNALS} /SYS_TOP_TB/framing_error
add wave -noupdate -expand -group TX /SYS_TOP_TB/DUT/u_UART/TX/P_DATA
add wave -noupdate -expand -group TX /SYS_TOP_TB/DUT/u_UART/TX/Data_Valid
add wave -noupdate -expand -group TX /SYS_TOP_TB/DUT/u_UART/TX/PAR_TYP
add wave -noupdate -expand -group TX /SYS_TOP_TB/DUT/u_UART/TX/PAR_EN
add wave -noupdate -expand -group TX /SYS_TOP_TB/DUT/u_UART/TX/CLK
add wave -noupdate -expand -group TX /SYS_TOP_TB/DUT/u_UART/TX/RST
add wave -noupdate -expand -group TX -color Yellow -itemcolor Yellow /SYS_TOP_TB/DUT/u_UART/TX/TX_OUT
add wave -noupdate -expand -group TX /SYS_TOP_TB/DUT/u_UART/TX/busy
add wave -noupdate -expand -group TX_PARITY_BIT /SYS_TOP_TB/DUT/u_UART/TX/u2/data
add wave -noupdate -expand -group TX_PARITY_BIT /SYS_TOP_TB/DUT/u_UART/TX/u2/CLK
add wave -noupdate -expand -group TX_PARITY_BIT /SYS_TOP_TB/DUT/u_UART/TX/u2/RST
add wave -noupdate -expand -group TX_PARITY_BIT /SYS_TOP_TB/DUT/u_UART/TX/u2/data_valid
add wave -noupdate -expand -group TX_PARITY_BIT /SYS_TOP_TB/DUT/u_UART/TX/u2/par_type
add wave -noupdate -expand -group TX_PARITY_BIT /SYS_TOP_TB/DUT/u_UART/TX/u2/par_bit
add wave -noupdate -group TX_SERIALIZER /SYS_TOP_TB/DUT/u_UART/TX/u0/P_DATA
add wave -noupdate -group TX_SERIALIZER /SYS_TOP_TB/DUT/u_UART/TX/u0/CLK
add wave -noupdate -group TX_SERIALIZER /SYS_TOP_TB/DUT/u_UART/TX/u0/RST
add wave -noupdate -group TX_SERIALIZER /SYS_TOP_TB/DUT/u_UART/TX/u0/Data_Valid
add wave -noupdate -group TX_SERIALIZER /SYS_TOP_TB/DUT/u_UART/TX/u0/ser_en
add wave -noupdate -group TX_SERIALIZER /SYS_TOP_TB/DUT/u_UART/TX/u0/busy
add wave -noupdate -group TX_SERIALIZER -color Yellow /SYS_TOP_TB/DUT/u_UART/TX/u0/ser_data
add wave -noupdate -group TX_SERIALIZER /SYS_TOP_TB/DUT/u_UART/TX/u0/ser_done
add wave -noupdate -group TX_SERIALIZER /SYS_TOP_TB/DUT/u_UART/TX/u0/register
add wave -noupdate -group TX_SERIALIZER /SYS_TOP_TB/DUT/u_UART/TX/u0/counter
add wave -noupdate -group TX_FSM /SYS_TOP_TB/DUT/u_UART/TX/u1/data_valid
add wave -noupdate -group TX_FSM /SYS_TOP_TB/DUT/u_UART/TX/u1/par_en
add wave -noupdate -group TX_FSM /SYS_TOP_TB/DUT/u_UART/TX/u1/ser_done
add wave -noupdate -group TX_FSM /SYS_TOP_TB/DUT/u_UART/TX/u1/CLK
add wave -noupdate -group TX_FSM /SYS_TOP_TB/DUT/u_UART/TX/u1/RST
add wave -noupdate -group TX_FSM /SYS_TOP_TB/DUT/u_UART/TX/u1/mux_sel
add wave -noupdate -group TX_FSM /SYS_TOP_TB/DUT/u_UART/TX/u1/busy
add wave -noupdate -group TX_FSM /SYS_TOP_TB/DUT/u_UART/TX/u1/ser_en
add wave -noupdate -group TX_FSM /SYS_TOP_TB/DUT/u_UART/TX/u1/present_state
add wave -noupdate -group TX_FSM /SYS_TOP_TB/DUT/u_UART/TX/u1/next_state
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/WR_DATA
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/U0_MEM/memory
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/W_CLK
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/W_RST
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/R_CLK
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/R_RST
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/R_INC
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/W_INC
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/RD_DATA
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/FULL
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/EMPTY
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/W_ADDR
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/U1_RD/R_PTR
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/W_PTR
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/R_ADDR
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/W2R_PTR
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/R2W_PTR
add wave -noupdate -group FIFO /SYS_TOP_TB/DUT/u_FIFO/R_PTR
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/RX_P_DATA
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/RX_Data_Valid
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/RdData
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/RdData_Valid
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/ALU_OUT
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/OUT_Valid
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/FIFO_FULL
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/CLK
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/RST
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/WrData
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/WrEN
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/ALU_FUN
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/Address
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/ALU_EN
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/CLK_EN
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/RdEN
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/FIFO_WR_DATA
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/CLK_DIV_EN
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/WR_INC
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/present_state
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/next_state
add wave -noupdate -expand -group SYS_CTRL /SYS_TOP_TB/DUT/u_SYS_CTRL/addr_reg
add wave -noupdate -group ALU /SYS_TOP_TB/DUT/u_ALU/A
add wave -noupdate -group ALU /SYS_TOP_TB/DUT/u_ALU/B
add wave -noupdate -group ALU /SYS_TOP_TB/DUT/u_ALU/ALU_FUN
add wave -noupdate -group ALU /SYS_TOP_TB/DUT/u_ALU/EN
add wave -noupdate -group ALU /SYS_TOP_TB/DUT/u_ALU/CLK
add wave -noupdate -group ALU /SYS_TOP_TB/DUT/u_ALU/RST
add wave -noupdate -group ALU /SYS_TOP_TB/DUT/u_ALU/ALU_OUT
add wave -noupdate -group ALU /SYS_TOP_TB/DUT/u_ALU/OUT_VALID
add wave -noupdate -group ALU /SYS_TOP_TB/DUT/u_ALU/ALU_OUT_COMB
add wave -noupdate -group ALU /SYS_TOP_TB/DUT/u_ALU/OUT_VALID_COMB
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/RdData
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/RdData_Valid
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/WrData
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/Address
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/WrEn
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/RdEn
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/CLK
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/RST
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/memory
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/REG0
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/REG1
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/REG2
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/REG3
add wave -noupdate -group RegFile /SYS_TOP_TB/DUT/u_RegFile/i
add wave -noupdate -group DATA_SYNC /SYS_TOP_TB/DUT/u_DATA_SYNC/unsync_bus
add wave -noupdate -group DATA_SYNC /SYS_TOP_TB/DUT/u_DATA_SYNC/bus_enable
add wave -noupdate -group DATA_SYNC /SYS_TOP_TB/DUT/u_DATA_SYNC/CLK
add wave -noupdate -group DATA_SYNC /SYS_TOP_TB/DUT/u_DATA_SYNC/RST
add wave -noupdate -group DATA_SYNC /SYS_TOP_TB/DUT/u_DATA_SYNC/sync_bus
add wave -noupdate -group DATA_SYNC /SYS_TOP_TB/DUT/u_DATA_SYNC/enable_pulse
add wave -noupdate -group DATA_SYNC /SYS_TOP_TB/DUT/u_DATA_SYNC/flops
add wave -noupdate -group DATA_SYNC /SYS_TOP_TB/DUT/u_DATA_SYNC/sync_bus_c
add wave -noupdate -group DATA_SYNC /SYS_TOP_TB/DUT/u_DATA_SYNC/pulse_gen_f
add wave -noupdate -group DATA_SYNC /SYS_TOP_TB/DUT/u_DATA_SYNC/pulse_gen_c
add wave -noupdate -group DATA_SYNC /SYS_TOP_TB/DUT/u_DATA_SYNC/i
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/RX_IN
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/prescale
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/PAR_EN
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/PAR_TYP
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/CLK
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/RST
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/P_DATA
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/data_valid
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/parity_error
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/framing_error
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/bit_cnt
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/edge_cnt
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/dat_samp_en
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/enable
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/par_chk_en
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/strt_chk_en
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/strt_glitch
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/stp_chk_en
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/deser_en
add wave -noupdate -group RX /SYS_TOP_TB/DUT/u_UART/RX/sampled_bit
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/PAR_EN
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/RX_IN
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/prescale
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/edge_cnt
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/bit_cnt
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/strt_glitch
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/par_err
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/stp_err
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/CLK
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/RST
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/enable
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/dat_samp_en
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/deser_en
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/data_valid
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/par_chk_en
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/strt_chk_en
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/stp_chk_en
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/present_state
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/next_state
add wave -noupdate -group RX_FSM /SYS_TOP_TB/DUT/u_UART/RX/u_FSM/data_valid_comb
add wave -noupdate -group RX_COUNTER /SYS_TOP_TB/DUT/u_UART/RX/u_counter/prescale
add wave -noupdate -group RX_COUNTER /SYS_TOP_TB/DUT/u_UART/RX/u_counter/enable
add wave -noupdate -group RX_COUNTER /SYS_TOP_TB/DUT/u_UART/RX/u_counter/CLK
add wave -noupdate -group RX_COUNTER /SYS_TOP_TB/DUT/u_UART/RX/u_counter/RST
add wave -noupdate -group RX_COUNTER /SYS_TOP_TB/DUT/u_UART/RX/u_counter/bit_cnt
add wave -noupdate -group RX_COUNTER /SYS_TOP_TB/DUT/u_UART/RX/u_counter/edge_cnt
add wave -noupdate -group RX_DATA_SAMPLER /SYS_TOP_TB/DUT/u_UART/RX/u_data_sampling/prescale
add wave -noupdate -group RX_DATA_SAMPLER /SYS_TOP_TB/DUT/u_UART/RX/u_data_sampling/edge_cnt
add wave -noupdate -group RX_DATA_SAMPLER /SYS_TOP_TB/DUT/u_UART/RX/u_data_sampling/RX_IN
add wave -noupdate -group RX_DATA_SAMPLER /SYS_TOP_TB/DUT/u_UART/RX/u_data_sampling/dat_samp_en
add wave -noupdate -group RX_DATA_SAMPLER /SYS_TOP_TB/DUT/u_UART/RX/u_data_sampling/CLK
add wave -noupdate -group RX_DATA_SAMPLER /SYS_TOP_TB/DUT/u_UART/RX/u_data_sampling/RST
add wave -noupdate -group RX_DATA_SAMPLER /SYS_TOP_TB/DUT/u_UART/RX/u_data_sampling/sampled_bit
add wave -noupdate -group RX_DATA_SAMPLER /SYS_TOP_TB/DUT/u_UART/RX/u_data_sampling/one_counter
add wave -noupdate -group RX_DATA_SAMPLER /SYS_TOP_TB/DUT/u_UART/RX/u_data_sampling/zero_counter
add wave -noupdate -group RX_CLK_DIV /SYS_TOP_TB/DUT/u_RX_CLK_DIV/i_ref_clk
add wave -noupdate -group RX_CLK_DIV /SYS_TOP_TB/DUT/u_RX_CLK_DIV/i_clk_en
add wave -noupdate -group RX_CLK_DIV /SYS_TOP_TB/DUT/u_RX_CLK_DIV/i_div_ratio
add wave -noupdate -group RX_CLK_DIV /SYS_TOP_TB/DUT/u_RX_CLK_DIV/o_div_clk
add wave -noupdate -group RX_CLKDIV_MUX /SYS_TOP_TB/DUT/u_CLKDIV_MUX/prescale
add wave -noupdate -group RX_CLKDIV_MUX /SYS_TOP_TB/DUT/u_CLKDIV_MUX/CLK_DIV
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/RST
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/PAR_TYP
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/PAR_EN
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/TX_P_DATA
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/TX_Data_Valid
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/TX_CLK
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/TX_OUT
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/TX_Busy
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/RX_IN
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/prescale
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/RX_CLK
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/RX_Data_Valid
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/RX_P_DATA
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/parity_error
add wave -noupdate -group UART /SYS_TOP_TB/DUT/u_UART/framing_error
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {1362299279 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {985194848 ps} {1904314823 ps}
