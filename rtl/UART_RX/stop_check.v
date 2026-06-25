module stop_check(

    // input declaration
    input wire stp_chk_en,
    input wire sampled_bit,
    input wire CLK,
    input wire RST,

    // output declaration
    output reg stp_err

);

wire stp_err_c;

assign stp_err_c=(stp_chk_en&&sampled_bit!=1'b1)?1'b1:1'b0;

always@(posedge CLK or negedge RST) begin
    if(!RST) begin
        stp_err <= 0;
    end
    else begin
        stp_err <= stp_err_c;
    end
end

endmodule
