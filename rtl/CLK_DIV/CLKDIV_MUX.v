
module CLKDIV_MUX #(parameter WIDTH = 8)  (

	// input ports
	input  wire [5:0]       prescale,
	
	// output ports
	output reg  [WIDTH-1:0] CLK_DIV

);


always @(*) begin

	case(prescale) 
	6'b100000 : begin
				CLK_DIV = 8'd1;
				end
	6'b010000 : begin
				CLK_DIV = 8'd2;
				end	
	6'b001000 : begin
				CLK_DIV = 8'd4;
				end	
	6'b000100 : begin
				CLK_DIV = 8'd8;
				end
	default   : begin
				CLK_DIV = 8'd1;
				end					
	endcase

  end	
   
endmodule