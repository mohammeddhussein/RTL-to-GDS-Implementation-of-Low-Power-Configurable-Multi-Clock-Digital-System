module TX_FSM (
  
  // input declaration
  input wire       data_valid,
  input wire       par_en,
  input wire       ser_done,
  input wire       CLK,RST,
  
  // output declaration
  output reg [1:0] mux_sel,
  output reg       busy,
  output reg       ser_en
  
);

// One-hot State Encoding
typedef enum bit [4:0] {
  IDLE  = 5'b00001,
  START = 5'b00010,
  DATA  = 5'b00100,
  PAR   = 5'b01000,
  STOP  = 5'b10000
} state;

state present_state, next_state;

// next state and output always block
always@(*) begin
  busy=0;
  ser_en=0;
  mux_sel=2'b01;  
  case(present_state)
    IDLE: begin
      if(data_valid)
        next_state=START;
      else
        next_state=IDLE;
    end
    START: begin
      busy=1;
      mux_sel=2'b00;
      next_state=DATA;       
    end
    DATA: begin
      busy=1;
      ser_en=1;
      mux_sel=2'b10;
      if(ser_done) begin
        if(par_en)
          next_state=PAR;
        else
          next_state=STOP;
      end
      else
        next_state=DATA;
    end
    PAR: begin
      busy=1;
      mux_sel=2'b11;
      ser_en=0;
      next_state=STOP;
    end
    STOP: begin
      busy=1;
      mux_sel=2'b01;
      ser_en=0;
      next_state=IDLE;
    end
    default: next_state=IDLE;
  endcase
end
  
// reset and registering output
always@(posedge CLK or negedge RST) begin
  if(!RST) begin
    present_state<=IDLE;
  end
  else begin
    present_state<=next_state;
  end
end
  
endmodule