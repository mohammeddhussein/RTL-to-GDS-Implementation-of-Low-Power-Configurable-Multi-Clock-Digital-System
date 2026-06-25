module RegFile #(parameter DATA_WIDTH=8, DEPTH=16, ADDR=4) (
	
	// input declaration
	input wire [DATA_WIDTH-1:0]  WrData,
	input wire [ADDR-1:0]        Address,
	input wire                   WrEn,
	input wire                   RdEn,
	input wire                   CLK,
	input wire                   RST,
	
	// output declaration
	output wire [DATA_WIDTH-1:0] REG0,
	output wire [DATA_WIDTH-1:0] REG1,
	output wire [DATA_WIDTH-1:0] REG2,
	output wire [DATA_WIDTH-1:0] REG3,
	output reg  [DATA_WIDTH-1:0] RdData,
	output reg 			         RdData_Valid

);

// Array of registers declaration
reg [DATA_WIDTH-1:0] memory [DEPTH-1:0];

integer i;

always@(posedge CLK or negedge RST) begin
	if(!RST) begin
		for(i=0;i<DEPTH;i=i+1) begin
			if(i==2)
				memory[i] <= 'b100000_01; // DEFAULT CONFIG: PRESCALE = 32, PAR_TYP = 0, PAR_EN = 1
			else if (i==3)
				memory[i] <= 'b00_100000; // DEFAULT PRESCALE: 32
			else
				memory [i] <= {DATA_WIDTH{1'b0}};
		end
    RdData <= 'b0;
	RdData_Valid <= 'b0;
	end
	else if(WrEn && !RdEn) begin	      // WRITE OPERATION
		memory[Address] <= WrData;
	end
	else if(RdEn && !WrEn) begin	      // READ  OPERATION
		RdData <= memory[Address];
		RdData_Valid <= 1'b1;
	end
	else begin
		RdData <= 0;
		RdData_Valid <= 0;
	end
end

// Assigning first 4 registers
assign REG0 = memory[0];
assign REG1 = memory[1];
assign REG2 = memory[2];
assign REG3 = memory[3];

endmodule