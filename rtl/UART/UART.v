module UART #(parameter DATA_WIDTH=8) (

    input                   RST,

    // UART CONFIG
    input                   PAR_TYP,
    input                   PAR_EN,

    // TX PORTS
    input [DATA_WIDTH-1:0]  TX_P_DATA,
    input                   TX_Data_Valid,
    input                   TX_CLK,
    output                  TX_OUT,
    output                  TX_Busy,

    // RX PORTS
    input                   RX_IN,
    input [5:0]             prescale,
    input                   RX_CLK,
    output                  RX_Data_Valid,
    output [DATA_WIDTH-1:0] RX_P_DATA,
    output                  parity_error,
    output                  framing_error
);

UART_TX TX(
    .P_DATA(TX_P_DATA),
    .Data_Valid(TX_Data_Valid),
    .PAR_TYP(PAR_TYP),
    .PAR_EN(PAR_EN),
    .CLK(TX_CLK),
    .RST(RST),
    .TX_OUT(TX_OUT),
    .busy(TX_Busy)
);

UART_RX RX(
    .RX_IN(RX_IN),
    .prescale(prescale),
    .PAR_TYP(PAR_TYP),
    .PAR_EN(PAR_EN),
    .CLK(RX_CLK),
    .RST(RST),
    .P_DATA(RX_P_DATA),
    .data_valid(RX_Data_Valid),
    .parity_error(parity_error),
    .framing_error(framing_error)
);

endmodule