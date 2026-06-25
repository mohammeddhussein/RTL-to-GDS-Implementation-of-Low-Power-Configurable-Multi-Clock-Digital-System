module edge_bit_counter (

    // input  declaration
    input wire [5:0] prescale,
    input wire enable,
    input wire CLK,
    input wire RST,

    // output declaration
    output reg [3:0] bit_cnt,  // max value: 'd11, 'b1011
    output reg [4:0] edge_cnt  // max value: 'd31, 'b11111

);

always@(posedge CLK or negedge RST) begin

    if(!RST) begin
        edge_cnt<=0;
        bit_cnt<=0;
    end

    else if(enable&&bit_cnt<'d11) begin
        if(edge_cnt<prescale-1) begin
            edge_cnt<=edge_cnt+1;
        end
        else begin
            bit_cnt<=bit_cnt+1;
            edge_cnt<=0;
        end
    end

    else begin
        bit_cnt<=0;
    end
    
    /*
    else if(prescale=='d8) begin
        if(enable&&bit_cnt<'d11) begin
            if(edge_cnt<'d7) begin
                edge_cnt<=edge_cnt+1;
            end
            else begin
                bit_cnt<=bit_cnt+1;
                edge_cnt<=0;
            end
        end
    end
    else if(prescale=='d16) begin
        if(enable&&bit_cnt<'d11) begin
            if(edge_cnt<'d15) begin
                edge_cnt<=edge_cnt+1;
            end
            else begin
                bit_cnt<=bit_cnt+1;
                edge_cnt<=0;
            end
        end        
    end
    else if(prescale=='d32) begin
        if(enable&&bit_cnt<'d11) begin
            if(edge_cnt<'d31) begin
                edge_cnt<=edge_cnt+1;
            end
            else begin
                bit_cnt<=bit_cnt+1;
                edge_cnt<=0;
            end
        end         
    end
    */
end
endmodule
