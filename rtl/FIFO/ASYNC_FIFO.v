module ASYNC_FIFO #(parameter BUS_WIDTH = 8, ADDR=3 ,DEPTH=6) (

    // input declarations
    input wire [BUS_WIDTH-1:0]  WR_DATA,
    input wire                  W_CLK,
    input wire                  W_RST,
    input wire                  W_INC,
    input wire                  R_CLK,
    input wire                  R_RST,
    input wire                  R_INC,


    // output declarations
    output wire [BUS_WIDTH-1:0] RD_DATA,
    output wire                 FULL,
    output wire                 EMPTY

);

// Internal Signals
wire [ADDR-1:0] W_ADDR;
wire [ADDR-1:0] R_ADDR;
wire [ADDR:0] W2R_PTR;
wire [ADDR:0] R2W_PTR;
wire [ADDR:0] W_PTR;
wire [ADDR:0] R_PTR;

FIFO_MEMORY #(.DEPTH(DEPTH)) U0_MEM (
    .WR_DATA(WR_DATA),
    .W_ADDR(W_ADDR),
    .R_ADDR(R_ADDR),
    .W_INC(W_INC),
    .W_FULL(FULL),
    .W_CLK(W_CLK),
    // .R_CLK(R_CLK),
    .W_RST(W_RST),
    // .R_EMPTY(EMPTY),
    // .R_INC(R_INC),
    .RD_DATA(RD_DATA)
);

FIFO_WR U1_WR (
    .W2R_PTR(W2R_PTR),
    .W_INC(W_INC),
    .W_CLK(W_CLK),
    .W_RST(W_RST),
    .W_PTR(W_PTR),
    .W_ADDR(W_ADDR),
    .W_FULL(FULL)
);

FIFO_RD U1_RD (
    .R2W_PTR(R2W_PTR),
    .R_INC(R_INC),
    .R_CLK(R_CLK),
    .R_RST(R_RST),
    .R_PTR(R_PTR),
    .R_ADDR(R_ADDR),
    .R_EMPTY(EMPTY)
);

DF_SYNC U2_WR_SYNC (
    .PTR(W_PTR),
    .CLK(W_CLK),
    .RST(W_RST),
    .SYNC_PTR(R2W_PTR)
);

DF_SYNC U3_RD_SYNC (
    .PTR(R_PTR),
    .CLK(R_CLK),
    .RST(R_RST),
    .SYNC_PTR(W2R_PTR)
);

endmodule
