module DF_SYNC (

    // input declarations
    input wire [3:0] PTR,
    input wire       CLK,
    input wire       RST,

    // output declarations
    output reg [3:0] SYNC_PTR

);

// Internal signals
reg [3:0] meta_flop;

// Data synchronizer
always@(posedge CLK or negedge RST) begin
    if(!RST) begin
        meta_flop <= 0;
        SYNC_PTR <= 0;
    end
    else begin
        meta_flop <= PTR;
        SYNC_PTR <= meta_flop;
    end
end

endmodule