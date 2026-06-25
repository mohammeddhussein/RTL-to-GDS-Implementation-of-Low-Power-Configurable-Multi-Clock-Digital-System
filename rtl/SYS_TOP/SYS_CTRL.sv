module SYS_CTRL #(parameter DATA_WIDTH = 8) (

    // INPUT PORTS
    input wire [DATA_WIDTH-1:0]     RX_P_DATA,
    input wire                      RX_Data_Valid,
    input wire [DATA_WIDTH-1:0]     RdData,
    input wire                      RdData_Valid,
    input wire [(DATA_WIDTH*2)-1:0] ALU_OUT,
    input wire                      OUT_Valid,
    input wire                      FIFO_FULL,
    input wire                      CLK,
    input wire                      RST,

    // OUTPUT PORTS
    output reg [DATA_WIDTH-1:0]     FIFO_WR_DATA,
    output reg [DATA_WIDTH-1:0]     WrData,
    output reg                      WrEN,
    output reg [3:0]                ALU_FUN,
    output reg [3:0]                Address,
    output reg                      ALU_EN,
    output reg                      CLK_EN,
    output reg                      RdEN,
    output reg                      CLK_DIV_EN,
    output reg                      WR_INC

);

///////////////////////////////////////////////////////////
////////////////////// Parameters /////////////////////////
///////////////////////////////////////////////////////////

localparam [DATA_WIDTH-1:0]         Wr_CMD        = 8'hAA,
                                    Rd_CMD        = 8'hBB,
                                    ALU_OP_CMD    = 8'hCC,
                                    ALU_NO_OP_CMD = 8'hDD;

///////////////////////////////////////////////////////////
//////////////// Gray-code State Encoding /////////////////
///////////////////////////////////////////////////////////

typedef enum bit [3:0] {

    IDLE       = 'b0000,
    WR_ADDRESS = 'b0001,
    RD_ADDRESS = 'b0011,
    WRITE      = 'b0010,
    READ       = 'b0110,
    ALU_OP_A   = 'b0111,
    ALU_OP_B   = 'b0101,
    ALU_FUNC   = 'b0100,
    FIFO_WR    = 'b1100,
    ALU_READ_1 = 'b1101,
    ALU_READ_2 = 'b1111
    
} state;

state present_state, next_state;

////////////////////////////////////////////////////////////
/////////////////////// Registers //////////////////////////
////////////////////////////////////////////////////////////

reg [3:0] ALU_FUN_reg;
reg [3:0]  addr_reg;
// reg        WR_INC_c;

////////////////////////////////////////////////////////////
/////////////////// Combinational block ////////////////////
////////////////////////////////////////////////////////////

always@(*) begin

    CLK_DIV_EN = 1;
    FIFO_WR_DATA = 0;
    WrData = 0;
    WrEN = 0;
    Address = 0;
    RdEN = 0;
    ALU_FUN = 0;
    ALU_EN = 0;
    CLK_EN = 0;
    WR_INC = 0;

    case(present_state)
    IDLE: begin
        if(RX_Data_Valid & RX_P_DATA == Wr_CMD) begin
            next_state = WR_ADDRESS;
        end
        else if(RX_Data_Valid & RX_P_DATA == Rd_CMD) begin
            next_state = RD_ADDRESS;
        end
        else if(RX_Data_Valid & RX_P_DATA == ALU_OP_CMD) begin
            next_state = ALU_OP_A;
        end
        else if(RX_Data_Valid & RX_P_DATA == ALU_NO_OP_CMD) begin
            next_state = ALU_FUNC;
        end
        else begin
            next_state = IDLE;
        end
    end
    WR_ADDRESS: begin
        if(RX_Data_Valid) begin
            Address = RX_P_DATA;
            next_state = WRITE;
        end
        else begin
            next_state = WR_ADDRESS;
        end
    end
    RD_ADDRESS: begin
        if(RX_Data_Valid) begin
            Address = RX_P_DATA;
            next_state = READ;
            end
        else begin
            next_state = RD_ADDRESS;
        end        
    end
    WRITE: begin
        if(RX_Data_Valid) begin
            WrEN = 1;
            WrData = RX_P_DATA;
            Address = addr_reg;
            next_state = IDLE;
        end
        else begin
            next_state = WRITE;
        end
    end
    READ: begin
        RdEN = 1;
        Address = addr_reg;
        if(RdData_Valid) begin
            next_state = FIFO_WR;
        end
        else begin
            next_state = READ;
        end
    end
    FIFO_WR: begin
        RdEN=1;
        FIFO_WR_DATA=RdData;
        if(!FIFO_FULL) begin
            WR_INC = 1;
        end
        else begin
            WR_INC = 0;
            next_state = FIFO_WR;
        end
        next_state=IDLE;
    end
    ALU_OP_A: begin
        if(RX_Data_Valid) begin
            WrEN = 1;
            Address = 'd0;
            WrData = RX_P_DATA;
            next_state = ALU_OP_B;
        end
        else begin
            next_state = ALU_OP_A;
        end        

    end
    ALU_OP_B: begin
        if(RX_Data_Valid) begin
            WrEN = 1;
            Address = 'd1;
            WrData = RX_P_DATA;
            next_state = ALU_FUNC;
        end
        else begin
            next_state = ALU_OP_B;
        end     
    end
    ALU_FUNC: begin
        if(RX_Data_Valid) begin
            ALU_EN=1;
            CLK_EN=1;
            ALU_FUN=RX_P_DATA;
            // if(!FIFO_FULL) begin
            //     WR_INC_c=1;
            // end
            // else begin
            //     WR_INC_c=0;
            //     next_state = ALU_FUNC;
            // end            
            next_state = ALU_READ_1;
        end
        else begin
            next_state = ALU_FUNC;
        end     
    end
    ALU_READ_1: begin
        ALU_EN=1;
        ALU_FUN = ALU_FUN_reg;
        CLK_EN=1;
        if(OUT_Valid) begin
            FIFO_WR_DATA = ALU_OUT[7:0];
            if(!FIFO_FULL) begin
                WR_INC=1;
            end
            else begin
                WR_INC=0;
                next_state = ALU_READ_1;
            end
            next_state = ALU_READ_2;
        end
        else begin
            next_state = ALU_READ_1;
        end
    end
    ALU_READ_2: begin
        CLK_EN = 1;
        ALU_EN = 1;
        ALU_FUN = ALU_FUN_reg;
        if(OUT_Valid) begin
            FIFO_WR_DATA = ALU_OUT[15:8];
            if(!FIFO_FULL) begin
                WR_INC=1;
            end
            else begin
                WR_INC=0;
                next_state = ALU_READ_2;
            end
            next_state = IDLE;
        end
        else begin
            next_state = ALU_READ_2;
        end
    end
    default: next_state = IDLE;
    endcase
    
end

//////////////////////////////////////////////////////////////
///////////////////// Sequential block ///////////////////////
//////////////////////////////////////////////////////////////

always@(posedge CLK or negedge RST) begin
    if(!RST) begin
        present_state <= IDLE;
        addr_reg <= 0;
        // WR_INC <= 0;
        ALU_FUN_reg <= 0;
    end
    else begin
        if(present_state == WR_ADDRESS | present_state == RD_ADDRESS) begin
            addr_reg <= Address;  
        end      
        present_state <= next_state;
        // WR_INC <= WR_INC_c;
        if(present_state == ALU_FUNC)
            ALU_FUN_reg <= ALU_FUN;
    end
end

endmodule
