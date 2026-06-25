module SYS_TOP #(parameter DATA_WIDTH = 8 , RF_ADDR = 4 , NUM_OF_CHAINS = 3) (

    ////////////////////// INPUT PORTS ////////////////////////

    // input wire                      scan_clk,
    // input wire                      scan_rst,
    // input wire                      test_mode,
    // input wire                      SE,
    // input wire  [NUM_OF_CHAINS-1:0] SI,
    input wire                      RST_N,
    input wire                      UART_CLK,
    input wire                      REF_CLK,
    input wire                      UART_RX_IN,

    ////////////////////// OUTPUT PORTS ////////////////////////
    
    // output wire [NUM_OF_CHAINS-1:0] SO,
    output wire                     UART_TX_O,
    output wire                     parity_error,
    output wire                     framing_error

);

///////////////////////////////////////////////////////////////
//////////////////// INTERNAL SIGNALS /////////////////////////
///////////////////////////////////////////////////////////////

wire [DATA_WIDTH-1:0]               RX_P_DATA;
wire [DATA_WIDTH-1:0]               RX_P_DATA_SYNC;
wire                                RX_Data_Valid;
wire                                RX_Data_Valid_SYNC;
wire [DATA_WIDTH-1:0]               RdData;
wire                                RdData_Valid;
wire [(2*DATA_WIDTH)-1:0]           ALU_OUT;
wire                                OUT_Valid;
wire                                FIFO_FULL;
wire [DATA_WIDTH-1:0]               TX_P_DATA;
wire [DATA_WIDTH-1:0]               FIFO_WR_DATA;
wire                                TX_CLK;
wire                                TX_Busy;
wire                                FIFO_EMPTY;
wire                                RX_IN;
wire                                RX_CLK;
wire                                WR_INC;
wire                                RD_INC;
wire                                RdEN;
wire                                CLK_DIV_EN;
wire                                ALU_EN;
wire [RF_ADDR-1:0]                  ALU_FUN;
wire [DATA_WIDTH-1:0]               WrData;
wire                                WrEN;
wire [RF_ADDR-1:0]                  Address;
wire [DATA_WIDTH-1:0]               CLK_DIV_RATIO;
wire                                UART_RST_SYNC;
wire                                REF_RST_SYNC;
wire                                CLK_EN;
wire                                ALU_CLK;
wire [DATA_WIDTH-1:0]               OP_A;
wire [DATA_WIDTH-1:0]               OP_B;
wire [5:0]                          prescale;
wire [DATA_WIDTH-1:0]               REG3;
wire [DATA_WIDTH-1:0]               UART_CONFIG;


/////////////////////////////////////////////////////////////////
//////////////////// Modules Instantiation //////////////////////
/////////////////////////////////////////////////////////////////

//////////////////////////// ALU ////////////////////////////////
ALU u_ALU (
    .CLK(ALU_CLK),
    .A(OP_A),
    .B(OP_B),
    .ALU_FUN(ALU_FUN),
    .EN(ALU_EN),
    .RST(REF_RST_SYNC),
    .ALU_OUT(ALU_OUT),
    .OUT_VALID(OUT_Valid)
);

CLK_GATE u_CLK_GATE (
    .CLK_EN(CLK_EN),
    .CLK(REF_CLK),
    .GATED_CLK(ALU_CLK)
);

////////////////////// ASYNC FIFO ///////////////////////
ASYNC_FIFO #(.DEPTH(8)) u_FIFO (
    .WR_DATA(FIFO_WR_DATA),
    .W_INC(WR_INC),
    .W_CLK(REF_CLK),
    .R_CLK(TX_CLK),
    .W_RST(REF_RST_SYNC),
    .R_RST(UART_RST_SYNC),
    .RD_DATA(TX_P_DATA),
    .R_INC(RD_INC),
    .FULL(FIFO_FULL),
    .EMPTY(FIFO_EMPTY)
);

///////////////////// RegFile ///////////////////////////
RegFile u_RegFile (
    .WrData(WrData),
    .Address(Address),
    .WrEn(WrEN),
    .RdEn(RdEN),
    .CLK(REF_CLK),
    .RST(REF_RST_SYNC),
    .RdData(RdData),
    .RdData_Valid(RdData_Valid),
    .REG0(OP_A),
    .REG1(OP_B),
    .REG2(UART_CONFIG),
    .REG3(REG3)
);

PULSE_GEN u_PULSE_GEN (
    .CLK(TX_CLK),
    .RST(UART_RST_SYNC),
    .signal_in(TX_Busy),
    .pulse_out(RD_INC)
);

///////////////////// UART ////////////////////////
UART u_UART (
    .RST(UART_RST_SYNC),
    .PAR_TYP(UART_CONFIG[1]),
    .PAR_EN(UART_CONFIG[0]),
    .TX_P_DATA(TX_P_DATA),
    .TX_Data_Valid(~FIFO_EMPTY),
    .TX_CLK(TX_CLK),
    .TX_OUT(UART_TX_O),
    .TX_Busy(TX_Busy),
    .RX_IN(UART_RX_IN),
    .prescale(UART_CONFIG[7:2]),
    .RX_CLK(RX_CLK),
    .RX_Data_Valid(RX_Data_Valid),
    .RX_P_DATA(RX_P_DATA),
    .parity_error(parity_error),
    .framing_error(framing_error)
);

///////////////// DATA SYNC //////////////////////
DATA_SYNC u_DATA_SYNC (
    .unsync_bus(RX_P_DATA),
    .bus_enable(RX_Data_Valid),
    .CLK(REF_CLK),
    .RST(REF_RST_SYNC),
    .sync_bus(RX_P_DATA_SYNC),
    .enable_pulse(RX_Data_Valid_SYNC)
);

////////////// SYSTEM CONTROLLER ////////////////
SYS_CTRL u_SYS_CTRL (
    .RX_P_DATA(RX_P_DATA_SYNC),
    .RX_Data_Valid(RX_Data_Valid_SYNC),
    .RdData(RdData),
    .RdData_Valid(RdData_Valid),
    .ALU_OUT(ALU_OUT),
    .OUT_Valid(OUT_Valid),
    .FIFO_FULL(FIFO_FULL),
    .CLK(REF_CLK),
    .RST(REF_RST_SYNC),
    .FIFO_WR_DATA(FIFO_WR_DATA),
    .WrData(WrData),
    .WrEN(WrEN),
    .ALU_FUN(ALU_FUN),
    .Address(Address),
    .ALU_EN(ALU_EN),
    .CLK_EN(CLK_EN),
    .RdEN(RdEN),
    .CLK_DIV_EN(CLK_DIV_EN),
    .WR_INC(WR_INC)
);

///////////// RESET SYNCHRONIZERS /////////////////
RST_SYNC u_REF_RST_SYNC (
    .RST(RST_N),
    .CLK(REF_CLK),
    .SYNC_RST(REF_RST_SYNC)
);

RST_SYNC u_UART_RST_SYNC (
    .RST(RST_N),
    .CLK(UART_CLK),
    .SYNC_RST(UART_RST_SYNC)
);

//////////////// CLOCK DIVIDERS /////////////////
CLK_DIV u_TX_CLK_DIV (
    .i_ref_clk(UART_CLK),
    .i_clk_en(CLK_DIV_EN),
    .i_rst(UART_RST_SYNC),
    .i_div_ratio({2'b00,6'd32}),
    .o_div_clk(TX_CLK)
);

CLK_DIV u_RX_CLK_DIV (
    .i_ref_clk(UART_CLK),
    .i_clk_en(CLK_DIV_EN),
    .i_rst(UART_RST_SYNC),
    .i_div_ratio(CLK_DIV_RATIO),
    .o_div_clk(RX_CLK)
);

CLKDIV_MUX u_CLKDIV_MUX (
    .prescale(REG3[5:0]),
    .CLK_DIV(CLK_DIV_RATIO)
);

endmodule
