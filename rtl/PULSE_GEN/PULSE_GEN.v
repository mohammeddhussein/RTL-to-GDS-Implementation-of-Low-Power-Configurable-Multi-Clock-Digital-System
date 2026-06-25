module PULSE_GEN #(parameter NUM_STAGES=2) (

    // input declaration
    input wire  CLK,
    input wire  RST,
    input wire  signal_in,
    
    // output declaration
    output wire pulse_out

);

// Internal signals
reg [NUM_STAGES-1:0] flops;
integer i;

// Pulse Generator
always@(posedge CLK or negedge RST) begin
    if(!RST) begin
        flops <= 'b0;
    end
    else begin
        flops[0] <= signal_in;
        for(i=0;i<NUM_STAGES-1;i=i+1) begin
            flops[i+1] <= flops[i];
        end
    end
end

// Assigning pulse out
assign pulse_out = ~flops[NUM_STAGES-1] & flops[NUM_STAGES-2];

endmodule