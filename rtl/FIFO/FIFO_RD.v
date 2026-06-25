module FIFO_RD #(parameter ADDR=3) (

    // input declarations
    input wire [ADDR:0]    R2W_PTR,
    input wire             R_INC,
    input wire             R_CLK,
    input wire             R_RST,

    // output declarations
    output wire [ADDR:0]   R_PTR,
    output wire [ADDR-1:0] R_ADDR,
    output wire            R_EMPTY

);

// Internal signals
reg [ADDR:0] R_PTR_BIN;

// Incrementing pointer
always@(posedge R_CLK or negedge R_RST) begin
    if(!R_RST) begin
        R_PTR_BIN <= 0;
    end
    else if(R_INC && !R_EMPTY) begin
        R_PTR_BIN <= R_PTR_BIN + 1;
    end
end

// Gray code conversion
assign R_PTR = (R_PTR_BIN >> 1) ^ R_PTR_BIN;

// Assigning Empty flag
assign R_EMPTY = (R2W_PTR == R_PTR); 

// Assigning address
assign R_ADDR = R_PTR_BIN[ADDR-1:0];

endmodule