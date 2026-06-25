module parity_check(

  // input declaration
  input wire [7:0] P_DATA,
  input wire       PAR_TYP,
  input wire       par_chk_en,
  input wire       sampled_bit,
  input wire       CLK,
  input wire       RST,

  // output declaration
  output reg       par_err

);

reg par_err_c;

always@(*) begin

  // Odd Parity
  if(par_chk_en&&PAR_TYP&&(~^P_DATA!=sampled_bit)) begin
    par_err_c=1;
  end

  // Even Parity
  else if(par_chk_en&&!PAR_TYP&&(^P_DATA!=sampled_bit)) begin
    par_err_c=1;
  end
  
  else begin
    par_err_c=0;
  end
    
end

always@(posedge CLK or negedge RST) begin
    if(!RST) begin
        par_err <= 0;
    end
    else begin
        par_err <= par_err_c;
    end
end

endmodule
