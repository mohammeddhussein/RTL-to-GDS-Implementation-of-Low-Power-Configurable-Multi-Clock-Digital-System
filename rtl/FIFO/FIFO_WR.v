module FIFO_WR #(parameter ADDR=3) (

    // input declarations
    input wire [ADDR:0]    W2R_PTR,
    input wire             W_INC,
    input wire             W_CLK,
    input wire             W_RST,

    // output declarations
    output wire [ADDR:0]   W_PTR,
    output wire [ADDR-1:0] W_ADDR,
    output wire            W_FULL

);

// Internal signals
reg [ADDR:0]             W_PTR_BIN;

// Incrementing pointer
always@(posedge W_CLK or negedge W_RST) begin
    if(!W_RST) begin
        W_PTR_BIN <= 0;
    end
    else if(W_INC && !W_FULL) begin
        W_PTR_BIN <= W_PTR_BIN + 1;
    end
end

// Gray code conversion
assign W_PTR = (W_PTR_BIN >> 1) ^ W_PTR_BIN;

// Assigning FULL flag
assign W_FULL = ({~W_PTR[ADDR:ADDR-1], W_PTR[ADDR-2:0]} == W2R_PTR);

// Assigning address
assign W_ADDR = W_PTR_BIN[ADDR-1:0];


endmodule

