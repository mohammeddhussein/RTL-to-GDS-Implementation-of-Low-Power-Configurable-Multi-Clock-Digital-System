module RST_SYNC #(parameter NUM_STAGES=2) (

    // input declaration
    input wire RST,
    input wire CLK,

    // output declaration
    output wire SYNC_RST
);

reg [NUM_STAGES-1:0] flops;
integer i;

always@(posedge CLK or negedge RST) begin
    if(!RST) begin
        flops<=0;
    end
    else begin
        flops[0]<=1'b1;
        for(i=0;i<NUM_STAGES-1;i=i+1) begin
            flops[i+1]<=flops[i];
        end
    end
end

assign SYNC_RST = flops[NUM_STAGES-1];

endmodule