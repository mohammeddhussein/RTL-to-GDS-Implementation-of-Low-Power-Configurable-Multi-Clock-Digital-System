module UART_RX (

    // input declaration
    input wire        RX_IN,
    input wire [5:0]  prescale,
    input wire        PAR_EN,
    input wire        PAR_TYP,
    input wire        CLK,
    input wire        RST,

    // output declaration
    output wire [7:0] P_DATA,
    output wire       data_valid,
    output wire       parity_error,
    output wire       framing_error

);

// internal signals
wire [3:0] bit_cnt;
wire [4:0] edge_cnt;
wire dat_samp_en;
wire enable;
wire par_chk_en;
wire strt_chk_en;
wire strt_glitch;
wire stp_chk_en;
wire deser_en;
wire sampled_bit;

deserializer u_deserializer (
    .sampled_bit(sampled_bit),
    .deser_en(deser_en),
    .edge_cnt(edge_cnt),
    .prescale(prescale),
    .P_DATA(P_DATA),
    .CLK(CLK),
    .RST(RST)
);

data_sampling u_data_sampling (
    .edge_cnt(edge_cnt),
    .dat_samp_en(dat_samp_en),
    .RX_IN(RX_IN),
    .prescale(prescale),
    .CLK(CLK),
    .RST(RST),
    .sampled_bit(sampled_bit)
);

edge_bit_counter u_counter (
    .enable(enable),
    .prescale(prescale),
    .bit_cnt(bit_cnt),
    .edge_cnt(edge_cnt),
    .CLK(CLK),
    .RST(RST)
);

RX_FSM u_FSM (
    .PAR_EN(PAR_EN),
    .RX_IN(RX_IN),
    .prescale(prescale),
    .par_chk_en(par_chk_en),
    .par_err(parity_error),
    .strt_chk_en(strt_chk_en),
    .strt_glitch(strt_glitch),
    .stp_chk_en(stp_chk_en),
    .stp_err(framing_error),
    .deser_en(deser_en),
    .CLK(CLK),
    .RST(RST),
    .edge_cnt(edge_cnt),
    .bit_cnt(bit_cnt),
    .enable(enable),
    .dat_samp_en(dat_samp_en),
    .data_valid(data_valid)
);

start_check u_start_check (
    .strt_chk_en(strt_chk_en),
    .sampled_bit(sampled_bit),
    .strt_glitch(strt_glitch),
    .CLK(CLK),
    .RST(RST)
);

stop_check u_stop_check (
    .stp_chk_en(stp_chk_en),
    .sampled_bit(sampled_bit),
    .stp_err(framing_error),
    .CLK(CLK),
    .RST(RST)
);

parity_check u_parity_check (
    .P_DATA(P_DATA),
    .PAR_TYP(PAR_TYP),
    .par_chk_en(par_chk_en),
    .sampled_bit(sampled_bit),
    .par_err(parity_error),
    .CLK(CLK),
    .RST(RST)
);

endmodule
