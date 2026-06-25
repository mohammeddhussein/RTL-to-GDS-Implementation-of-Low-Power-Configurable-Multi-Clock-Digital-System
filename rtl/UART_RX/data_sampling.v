module data_sampling (

    // input declaration
    input  wire [5:0] prescale,
    input  wire [4:0] edge_cnt,
    input  wire       RX_IN,
    input  wire       dat_samp_en,
    input  wire       CLK,
    input  wire       RST,

    // output declaration
    output wire       sampled_bit

);

reg [1:0] one_counter;  // counting ones
reg [1:0] zero_counter; // counting zeroes

always@(posedge CLK or negedge RST) begin
    if(!RST) begin
        //sampled_bit<=0;
        one_counter<=0;
        zero_counter<=0;
    end

    else if(dat_samp_en) begin        
        if(edge_cnt==prescale-1) begin
            zero_counter<=0;
            one_counter<=0;        
        end
        if((edge_cnt<(prescale/2)+2)&&edge_cnt>(prescale/2)-2) begin
            if(RX_IN)
                one_counter<=one_counter+1;
            else
                zero_counter<=zero_counter+1;
        end
        // if(edge_cnt==(prescale/2)+1) begin
        //     sampled_bit<=(one_counter>zero_counter)?1:0;
        // end
    end

    // else begin
    //     sampled_bit<=0;
    // end
end

assign sampled_bit = (one_counter>zero_counter) ? 1 : 0;

endmodule
