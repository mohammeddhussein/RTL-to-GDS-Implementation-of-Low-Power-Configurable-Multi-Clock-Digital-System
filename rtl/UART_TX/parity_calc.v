module parity_calc(
  
  // input declaration
  input wire [7:0] data,
  input wire       CLK,RST,
  input wire       data_valid,
  input wire       par_type,
  input wire       busy,
  // output declaration
  output reg       par_bit
  );

  reg [7:0] data_reg;

  always@(posedge CLK or negedge RST) begin
    if(!RST) begin
      par_bit<=0;
      data_reg<=0;
    end
    else if(data_valid&&!busy) begin
      data_reg<=data;
    end
    else begin
      if(par_type)
        par_bit<=~^data_reg;  // Odd Parity
      else
        par_bit<=^data_reg;   // Even Parity
    end 
  end
  
endmodule