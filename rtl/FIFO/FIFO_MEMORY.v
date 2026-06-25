module FIFO_MEMORY #(parameter BUS_WIDTH = 8, ADDR=3, DEPTH = 8) (

    // input declarations
    input wire [BUS_WIDTH-1:0]      WR_DATA,                 // Written data
    input wire [ADDR-1:0]           W_ADDR,                  // Write address
    input wire [ADDR-1:0]           R_ADDR,                  // Read address
    input wire                      W_INC,                   // Write increment
    input wire                      W_FULL,                  // Full flag
    input wire                      W_CLK,                   // Write clock
    // input wire                      R_CLK,                   // Read clock
    input wire                      W_RST,                   // Reset
    // input wire                      R_EMPTY,                 // Empty flag
    // input wire                      R_INC,                   // Read increment

    // output declarations
    output reg [BUS_WIDTH-1:0]      RD_DATA                  // Read data

);

// Internal signals
wire W_CLKEN;
// wire R_CLKEN;
reg [BUS_WIDTH-1:0] memory [DEPTH-1:0];                 // FIFO default depth is 6 bytes
integer i;                                              // Loop counter

// Writing data
always@(posedge W_CLK or negedge W_RST) begin
    if(!W_RST) begin
        for(i=0;i<DEPTH;i=i+1) begin
            memory[i] <= 0;
        end
        // RD_DATA<=0;
    end
    else if(W_CLKEN) begin
        memory [W_ADDR] <= WR_DATA;
    end
end

// Reading data
always@(*) begin
    // if(R_CLKEN) begin
    RD_DATA = memory [R_ADDR];
    // end
    // else begin
    //     RD_DATA = 0;
    // end
end

// always@(posedge R_CLK) begin
//     if (R_CLKEN) begin
//         RD_DATA <= memory [R_ADDR];
//     end
// end

// Assigning write clock enable
assign W_CLKEN = W_INC & ~W_FULL;

// Assigning read clock enable
// assign R_CLKEN = R_INC & !R_EMPTY;

endmodule
