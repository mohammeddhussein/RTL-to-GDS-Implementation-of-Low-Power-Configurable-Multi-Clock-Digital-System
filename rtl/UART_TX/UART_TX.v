module UART_TX(

    // input declaration
    input wire [7:0] P_DATA,
    input wire       Data_Valid,
    input wire       PAR_TYP,
    input wire       PAR_EN,
    input wire       CLK,
    input wire       RST,

    // output declaration
    output wire      TX_OUT,
    output wire      busy
);

    // internal signals
    wire [1:0] mux_sel;             // FSM output and MUX input
    wire       ser_en;              // data enable serializer input
    wire       ser_data;            // serializer output
    wire       ser_done;            // serializer flag
    wire       par_bit;             // parity calc output
    
    // serializer instantiation
    serializer u0 (
        .P_DATA(P_DATA),
        .CLK(CLK),
        .RST(RST),
        .Data_Valid(Data_Valid),
        .busy(busy),
        .ser_en(ser_en),
        .ser_done(ser_done),
        .ser_data(ser_data)
    );

    // FSM instantiation
    TX_FSM u1(
        .data_valid(Data_Valid),
        .par_en(PAR_EN),
        .ser_done(ser_done),
        .CLK(CLK),
        .RST(RST),
        .mux_sel(mux_sel),
        .busy(busy),
        .ser_en(ser_en)
    );

    parity_calc u2(
        .data(P_DATA),
        .CLK(CLK),
        .RST(RST),
        .data_valid(Data_Valid),
        .busy(busy),
        .par_type(PAR_TYP),
        .par_bit(par_bit)
    );

    // MUX instantiation
    mux_4x1 u3(
        .mux_sel(mux_sel),
        .ser_data(ser_data),
        .par_bit(par_bit),
        .CLK(CLK),
        .RST(RST),
        .TX_OUT(TX_OUT)
    );

endmodule