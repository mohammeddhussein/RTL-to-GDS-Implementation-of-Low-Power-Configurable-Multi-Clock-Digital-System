module deserializer (

    // input declaration
    input wire       deser_en,
    input wire       sampled_bit,
    input wire       CLK,
    input wire       RST,
    input wire [4:0] edge_cnt,
    input wire [5:0] prescale,

    // output declaration
    output reg [7:0] P_DATA

);

reg [2:0] counter;  // for pointing at current data bit

always@(posedge CLK or negedge RST) begin
    
    if(!RST) begin
        P_DATA<=0;
        counter<=0;
    end
    else if(deser_en&&counter<='d7&&edge_cnt==prescale-1) begin
        P_DATA[counter]<=sampled_bit;
        counter<=counter+1;
    end

end

endmodule
