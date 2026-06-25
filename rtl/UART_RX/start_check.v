module start_check (

    // input declaration
    input  wire strt_chk_en,
    input  wire sampled_bit,
    input  wire CLK,
    input  wire RST,

    // output declaration
    output reg strt_glitch

);

wire strt_glitch_c;

assign strt_glitch_c=(sampled_bit&&strt_chk_en)?1'b1:1'b0;

always@(posedge CLK or negedge RST) begin
    if(!RST) begin
        strt_glitch <= 0;
    end
    else begin
        strt_glitch <= strt_glitch_c;
    end
end

endmodule