module serializer (

  // input declaration
  input  wire [7:0]   P_DATA,
  input  wire         CLK,
  input  wire         RST,
  input  wire         Data_Valid,
  input  wire         ser_en,
  input  wire         busy,
  
  // output declaration
  output wire         ser_data,
  output wire         ser_done

);

// Internal signals
reg [7:0] register;
reg [3:0] counter;

always@(posedge CLK or negedge RST) begin
    if(!RST) begin
        register <= 0;
        counter <= 0;
    end
    else if(Data_Valid & !busy) begin
        register <= P_DATA;
        counter <= 0;
    end
    else if(ser_en) begin
        register <= register >> 1;
        counter <= counter + 1;
    end
    else begin
        counter <= 0;
    end
end

assign ser_data = register[0];

assign ser_done = (counter == 'b111) ? 1 : 0;

endmodule