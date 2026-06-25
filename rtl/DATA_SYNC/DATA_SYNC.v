module DATA_SYNC
 #(parameter BUS_WIDTH=8, parameter NUM_STAGES=2)
  (
    // input declarations
     input wire [BUS_WIDTH-1:0] unsync_bus,
     input wire                 bus_enable,
     input wire                 CLK,
     input wire                 RST,

    // output declarations
    output reg  [BUS_WIDTH-1:0] sync_bus,
    output reg                  enable_pulse
);

// Internal connections
reg  [NUM_STAGES-1:0] flops;             // Synchronizer FFs
wire [BUS_WIDTH-1:0]  sync_bus_c;        // Mux out
reg                   pulse_gen_f;       // Pulse Gen FF
wire                  pulse_gen_c;       // Combinational Pulse Gen Out

integer               i;                 // Loop counter

// Enable Synchronizer
always@(posedge CLK or negedge RST) begin
    if(!RST) begin
        flops<=0;
    end
    else begin
        flops[0] <= bus_enable;
        for(i=0; i<NUM_STAGES-1; i=i+1) begin
            flops[i+1] <= flops[i];
        end
    end

end

// Pulse Generator
always@(posedge CLK or negedge RST) begin
    if(!RST) begin
        pulse_gen_f <= 0;
    end
    else begin
        pulse_gen_f <= flops[NUM_STAGES-1];
    end
end

// Registering Outputs
always@(posedge CLK or negedge RST) begin
    if(!RST) begin
        sync_bus<=0;
        enable_pulse<=0;
    end
    else begin
        sync_bus <= sync_bus_c;
        enable_pulse <= pulse_gen_c;
    end
end

// Assigning Pulse Gen Out
assign pulse_gen_c = flops[NUM_STAGES-1] & ~pulse_gen_f;

// Multiplexing
assign sync_bus_c  = pulse_gen_c ? unsync_bus : sync_bus; 

endmodule