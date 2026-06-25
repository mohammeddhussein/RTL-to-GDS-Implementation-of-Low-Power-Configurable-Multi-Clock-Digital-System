module ALU #(parameter DATA_WIDTH=8, FUN_WIDTH=4, OUT_WIDTH=DATA_WIDTH*2) (
  
  // input declaration
  input wire [DATA_WIDTH-1:0] A,
  input wire [DATA_WIDTH-1:0] B,
  input wire [FUN_WIDTH-1:0]  ALU_FUN,
  input wire                  EN,
  input wire                  CLK,
  input wire                  RST,

  // output declaration
  output reg [OUT_WIDTH-1:0] ALU_OUT,
  output reg                 OUT_VALID
);

// internal signals
reg [OUT_WIDTH-1:0]          ALU_OUT_COMB;
reg                          OUT_VALID_COMB;

// Combinational block
always@(*) begin

  ALU_OUT_COMB   = 0;
  OUT_VALID_COMB = 0;

  if(EN) begin
    OUT_VALID_COMB = 1;
    case(ALU_FUN)
      4'b0000: begin
        ALU_OUT_COMB=A+B; 
      end
      4'b0001: begin
        ALU_OUT_COMB=A-B;
      end
      4'b0010: begin
        ALU_OUT_COMB=A*B;
      end
      4'b0011: begin
        ALU_OUT_COMB=A/B;
      end
      4'b0100: begin
        ALU_OUT_COMB=A&B;
      end
      4'b0101: begin
        ALU_OUT_COMB=A|B;
      end
      4'b0110: begin
        ALU_OUT_COMB=~(A&B);
      end
      4'b0111: begin
        ALU_OUT_COMB=~(A|B);
      end
      4'b1000: begin
        ALU_OUT_COMB=A^B;
      end
      4'b1001: begin
        ALU_OUT_COMB=~(A^B);
      end
      4'b1010: begin
        ALU_OUT_COMB=(A==B)?2'd1:0;
      end
      4'b1011: begin
        ALU_OUT_COMB=(A>B)?2'd2:0;
      end
      4'b1100: begin
        ALU_OUT_COMB=(A<B)?2'd3:0;
      end
      4'b1101: begin
        ALU_OUT_COMB=A>>1;
      end
      4'b1110: begin
        ALU_OUT_COMB=A<<1;
      end
      default: begin
        ALU_OUT_COMB   = 0;
        OUT_VALID_COMB = 0;
      end
    endcase
  end

  else begin
    ALU_OUT_COMB   = 0;
    OUT_VALID_COMB = 0;
  end

end

// Sequential block
always@(posedge CLK or negedge RST) begin
  if(!RST) begin
    ALU_OUT <= 0;
    OUT_VALID <= 0;
  end
  else begin
    ALU_OUT   <= ALU_OUT_COMB;
    OUT_VALID <= OUT_VALID_COMB;
  end

  end
  
endmodule