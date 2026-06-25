`timescale 1ns/1ps

module SYS_TOP_TB;

////////////////////////////////////////////////////////////////////
/////////////////////////// PARAMETERS /////////////////////////////
////////////////////////////////////////////////////////////////////

parameter DATA_WIDTH = 8;
parameter REF_CLK_PERIOD = 20;                // 50 MHz
parameter UART_CLK_PERIOD = 271.267;          // 3.686 MHz
parameter TX_CLK_PERIOD = UART_CLK_PERIOD*32; // 115.2 KHz

////////////////////////////////////////////////////////////////////
////////////////////////// TB SIGNALS //////////////////////////////
////////////////////////////////////////////////////////////////////

reg RST_N;
reg UART_CLK;
reg REF_CLK;
reg UART_RX_IN;

wire UART_TX_O;
wire parity_error;
wire framing_error;

///////////////////////////////////////////////////////////////////
/////////////////////// Initial blocks ////////////////////////////
///////////////////////////////////////////////////////////////////

initial begin

    // Save waveform
    $dumpfile("SYS_TOP.vcd");
    $dumpvars;

    REF_CLK=1;
    UART_CLK=1;
    UART_RX_IN=1;
    RST_N = 0;
    #REF_CLK_PERIOD;
    RST_N = 1;
    #REF_CLK_PERIOD;
    

end

initial begin


    ////////////////// TEST CASE 1: WRITE ////////////////////////
    $display("TEST CASE 1: WRITE");
    // Frame 0 - Wr_CMD
    DATA_IN(8'hAA,0);
    CHK_RX_FRAME(8'hAA,0);

    // Frame 1 - Address
    DATA_IN(8'h04,0);
    CHK_RX_FRAME(8'h04,1);

    // Frame 2 - Wr_Data
    DATA_IN(8'b10101010,0);
    CHK_RX_FRAME(8'hAA,2);

    // #2000;


    ////////////////// TEST CASE 2: READ ////////////////////////
    $display("TEST CASE 2: READ");
    // Frame 0 - Rd_CMD
    DATA_IN(8'hBB,0);
    CHK_RX_FRAME(8'hBB,0);

    // Frame 1 - Address
    DATA_IN(8'h04,0);
    CHK_RX_FRAME(8'h04,1);

    $display("time: %0t ns", $time);

    ///////////////////// UART OUT 1 ////////////////////////////
    CHK_TX_OUT(8'b10101010,1);
    // #(TX_CLK_PERIOD * 11);

    // @(negedge DUT.u_FIFO.R_INC) $display("RD_DATA = %b at time %0t ns", DUT.u_FIFO.RD_DATA,$time);


    //////////////// TEST CASE 3: ALU_OP ////////////////////////
    $display("TEST CASE 3: ALU_OP");
    // Frame 0 - ALU_OP_CMD
    DATA_IN(8'hCC,0);
    CHK_RX_FRAME(8'hCC,0);

    // Frame 1 - OP_A
    DATA_IN(8'hFF,0);
    CHK_RX_FRAME(8'hFF,1);

    // Frame 2 - OP_B
    DATA_IN(8'hEE,0);
    CHK_RX_FRAME(8'hEE,2);

    // Frame 3 - ALU_FUN
    DATA_IN(8'h02,0);
    CHK_RX_FRAME(8'h02,3);

    ///////////////////// UART OUT 2 ////////////////////////////
    CHK_TX_OUT(8'b00010010,2);    
    // #(TX_CLK_PERIOD * 11);

    ///////////////////// UART OUT 3 ////////////////////////////
    CHK_TX_OUT(8'b11101101,3);
    #(TX_CLK_PERIOD * 11);

    //////////////// TEST CASE 4: ALU_NO_OP /////////////////////
    $display("TEST CASE 4: ALU_NO_OP");
    // Frame 0 - ALU_OP_CMD
    DATA_IN(8'hDD,0);
    CHK_RX_FRAME(8'hDD,0);

    // Frame 1 - ALU_FUN
    DATA_IN  (8'h0B,0);
    CHK_RX_FRAME(8'h0B,1);

    ///////////////////// UART OUT 4 ////////////////////////////
    CHK_TX_OUT('h02,4);    
    // #(TX_CLK_PERIOD * 11);

    ///////////////////// UART OUT 5 ////////////////////////////    
    CHK_TX_OUT(8'b00000000,5);    
    // #(TX_CLK_PERIOD * 11);

    // #100000;

    //////////////////// TEST CASE 5: WRITE /////////////////////
    DATA_IN(8'hAA,0);
    CHK_RX_FRAME(8'hAA,0);
    DATA_IN(8'h06,0);
    CHK_RX_FRAME(8'h06,1);
    DATA_IN(8'hFF,00);
    CHK_RX_FRAME(8'hFF,2);
    #100000;


    $stop;

end

/////////////////////////////////////////////////////////////////////
/////////////////////////////// TASKS ///////////////////////////////
/////////////////////////////////////////////////////////////////////

task DATA_IN;
 input [DATA_WIDTH-1:0]  DATA;
 input                   PAR_TYP;
 integer                 i;

 begin
	
	#TX_CLK_PERIOD; 
	UART_RX_IN = 1'b0;           // Start Bit

	for(i=0; i<8; i=i+1) begin
		#TX_CLK_PERIOD;  		
		UART_RX_IN = DATA[i];    // Data stream
	end 

	#TX_CLK_PERIOD;
    if(PAR_TYP) 
	    UART_RX_IN = ~^DATA;     // Odd  Parity
    else
        UART_RX_IN = ^DATA;      // Even Parity
	
	#TX_CLK_PERIOD;  
	UART_RX_IN = 1'b1;           // Stop Bit
	
 end
endtask

task CHK_RX_FRAME;
input [DATA_WIDTH-1:0] expec_out;
input [3:0] FRAME_NUM;
begin
    @(posedge DUT.u_UART.RX_Data_Valid)
    if(expec_out==DUT.u_UART.RX_P_DATA)
        $display("Frame %0h has been received with data value = 0x%h at time = %0t ns",FRAME_NUM+1,DUT.u_UART.RX_P_DATA,$time);
    else
        $display("Frame %0h has failed with data value = 0x%h at time = %0t ns",FRAME_NUM+1,DUT.u_UART.RX_P_DATA,$time);
end
endtask

task CHK_TX_OUT;
 input  [DATA_WIDTH-1:0] DATA;
 input  [3:0]            FRAME_NUM;
 
 reg    [10:0]  gener_out, expec_out;     // longest frame = 11 bits (1-start,1-stop,8-data,1-parity)
 reg            parity_bit;
 integer i;

 begin
 
	@(posedge DUT.u_UART.TX.busy)
	for(i=0; i<11; i=i+1)
		begin
		#(TX_CLK_PERIOD) gener_out[i] = UART_TX_O;
		end

    if(DUT.u_RegFile.REG2[0])                       // PARITY ENABLE
		if(DUT.u_RegFile.REG2[1])                   // PARITY TYPE
			parity_bit = ~^DATA;
		else
			parity_bit = ^DATA;
	else
			parity_bit = 1'b1;

    if(DUT.u_RegFile.REG2[0])                       // PARITY ENABLE
		expec_out = {1'b1,parity_bit,DATA,1'b0};
	else
		expec_out = {1'b1,1'b1,DATA,1'b0};
			
	if(gener_out == expec_out) 
		begin
			$display("UART frame %0d has been transmitted with frame value = [%b][%b][%b][%b]",
             FRAME_NUM,gener_out[10],gener_out[9], gener_out[8:1],gener_out[0]);
		end
	else
		begin
			$display("UART frame %0d has failed with frame value = [%b][%b][%b][%b]",
             FRAME_NUM,gener_out[10],gener_out[9], gener_out[8:1],gener_out[0]);
		end
 end
endtask


/////////////////////////////////////////////////////////////////////////
////////////////////////// CLOCK GENERATORS /////////////////////////////
/////////////////////////////////////////////////////////////////////////

// REF CLK GEN
always #(REF_CLK_PERIOD/2)  REF_CLK = ~REF_CLK; 

// UART CLK GEN
always #(UART_CLK_PERIOD/2) UART_CLK = ~UART_CLK;


/////////////////////////////////////////////////////////////////////////
///////////////////////// DUT Instantiation /////////////////////////////
/////////////////////////////////////////////////////////////////////////

SYS_TOP DUT(.*);

endmodule
