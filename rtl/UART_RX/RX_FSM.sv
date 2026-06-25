module RX_FSM (

    // input declaration
    input wire       PAR_EN,
    input wire       RX_IN,
    input wire [5:0] prescale,
    input wire [4:0] edge_cnt,
    input wire [3:0] bit_cnt,
    input wire       strt_glitch,
    input wire       par_err,
    input wire       stp_err,
    input wire       CLK,
    input wire       RST,

    // output declaration
    output reg       enable,
    output reg       dat_samp_en,
    output reg       deser_en,
    output reg       data_valid,
    output reg       par_chk_en,
    output reg       strt_chk_en,
    output reg       stp_chk_en

);

// One-Hot State Encoding
typedef enum bit [4:0] { 
    IDLE=   'b00001,
    START=  'b00010,
    DATA=   'b00100,
    PARITY= 'b01000,
    STOP=   'b10000
} state;

state present_state, next_state;   // Present state and Next state

reg data_valid_comb;               // Combinational Data Valid

// Combinational block
always@(*) begin

    enable = 0;
    dat_samp_en = 0;
    deser_en = 0;
    data_valid_comb = 0;
    strt_chk_en = 0;
    par_chk_en = 0;
    stp_chk_en = 0;
    case(present_state)
        IDLE: begin
            if(!RX_IN) begin
                next_state = START;
            end
            else begin
                next_state = IDLE;
            end
        end
        
        START: begin
            dat_samp_en = 1;
            enable = 1;
            if(!strt_glitch) begin
                if(bit_cnt=='d0&&edge_cnt==prescale-1) begin
                    strt_chk_en = 1;
                    next_state = DATA;
                end
                else begin
                    next_state = START;
                end
            end
            else begin
                next_state = IDLE;
            end
        end

        DATA: begin
            strt_chk_en = 0;
            deser_en = 1;
            dat_samp_en = 1;
            enable = 1;            
            if(bit_cnt=='d8 && edge_cnt==prescale-1) begin
                if(PAR_EN)
                    next_state = PARITY;
                else
                    next_state = STOP;
            end
            else
                next_state = DATA;
        end

        PARITY: begin
            dat_samp_en = 1;
            enable = 1;            

            if(bit_cnt=='d9&&edge_cnt==prescale-2) begin
                par_chk_en = 1;
            end
            else begin
                par_chk_en = 0; 
            end
            if(bit_cnt=='d9&&edge_cnt==prescale-1) begin
                if(!par_err)
                    next_state = STOP;
                else
                    next_state = IDLE;
            end
            else begin
                next_state = PARITY;
            end

        end

        STOP: begin
            dat_samp_en = 1;
            enable = 1;
            par_chk_en = 0;

            if((bit_cnt=='d9 || bit_cnt=='d10)&&edge_cnt==prescale-2) begin
                stp_chk_en=1;                 
            end
            else begin
                stp_chk_en=0;                 
            end

            if((bit_cnt=='d9 || bit_cnt=='d10)&&edge_cnt==prescale-1) begin
                if(!stp_err) begin
                    data_valid_comb = 1;
                    next_state = IDLE;
                end
                else begin
                    if(!RX_IN) begin
                        next_state = START;
                    end
                    else begin
                        next_state = IDLE;
                    end
                end
            end
            else begin
                next_state = STOP;
            end        
        end

        default: next_state = IDLE;

    endcase
end

// Sequential block
always@(posedge CLK or negedge RST) begin
    if(!RST) begin
        present_state <= IDLE;
        data_valid <= 0;
    end
    else begin
        present_state <= next_state;
        data_valid <= data_valid_comb;
    end
end

endmodule