module SPI_APB_SLAVE(input PCLK,
                         input PRESET_N,
                         input [2:0]PADDR_i,
                         input PWRITE_i,
                         input PSEL_i,
                         input PENABLE_i,
                         input [7:0]PWDATA_i,
                         input ss_i,
                         input [7:0]miso_data_i,
                         input receive_data_i,
                         input tip_i,

                         output reg [7:0]PRDATA_o,
                         output mstr_o,
                         output cpol_o,
                         output cpha_o,
                         output lsbfe_o,
                         output spiswai_o,
                         output [2:0]sppr_o,
                         output [2:0]spr_o,
                         output spi_interrupt_request_o,
                         output PREADY_o,
                         output PSLVERR_o,
                         output reg send_data_o,
                         output reg [7:0]mosi_data_o,
                         output reg[1:0]spi_mode_o
                         );
        //DATA width and ADDRESS width constants
        //'define SPI_APB_DATA_WIDTH 8
        //'define SPI_REG_WIDTH 8
        //'define SPI_APB_ADDR_WIDTH 3

        // APB state registers
        reg [1:0]STATE,NEXTSTATE;

        // SPI state registers
        //reg [1:0]spi_mode_o
        reg [1:0]NEXT_MODE;

        // CONTROL BUS 1
        reg [7:0]SPI_CR_1;
    	// CONTROL BUS 2
  	reg [7:0]SPI_CR_2;

        // BAUDRATE REGISTER
        reg [7:0]SPI_BR;

        // STATUS REGISTER
        reg [7:0]SPI_SR;

        // DATA REGISTER
        reg [7:0]SPI_DR;

        // interrupts and status flags

        wire spif;      //bit in status register
        wire sptef;     //bit in status register
        wire modf;      //bit in status register
        wire modfen;    //bit in control register2
        wire spe;       //bit in control register1
        wire spie;      // bit in control register 1 interrupt enable when spif and modf signals are active
        wire ssoe;      // slave select output enable
        wire sptie;     // bit in control register 1 ,interrupt enable when sptef signals are active


        reg wr_enb;     // write enable
        reg rd_enb;     //read enable


        // PARAMETER DECLARATION FOR APB STATES

        parameter IDLE = 2'b00;
        parameter SETUP = 2'b01;
        parameter ENABLE = 2'b10;

        //PARAMETER DECLARATION FOR SPI STATES

        parameter spi_run = 2'b00;
        parameter spi_wait = 2'b01;
        parameter spi_stop = 2'b10;
 // SEQUENTIAL LOGIC FOR APB FSM
        always@(posedge PCLK,negedge PRESET_N)
                begin
                if(!PRESET_N)
                STATE <= IDLE;
                else
                STATE <= NEXTSTATE;
                end


        // COMBINATIONAL LOGIC FOR APB FSM

        always@(*)
                begin

                NEXTSTATE <= IDLE;
                        case(STATE)
                        IDLE:
                                begin
                                if(PSEL_i && (~PENABLE_i))
                                NEXTSTATE <= SETUP;
                                else if(!PSEL_i)
                                NEXTSTATE <= IDLE;
                                end

                        SETUP :
                                begin
                                if(PSEL_i && PENABLE_i)
                                NEXTSTATE <= ENABLE;
                                else if(PSEL_i && ~PENABLE_i)
                                NEXTSTATE <= SETUP;
                                else
                                NEXTSTATE <= IDLE;
                                end

                        ENABLE :
                                 begin
                                 if(PSEL_i && !PENABLE_i)
                                 NEXTSTATE <= SETUP;
				 else if(PSEL_i && PENABLE_i)
			         NEXTSTATE <= ENABLE;
                                 else
                                 NEXTSTATE <= IDLE;
                                 end
                        endcase

                end
        // SEQUENTIAL LOGIC FOR SPI FSM

        always@(posedge PCLK,negedge PRESET_N)
                begin
                if(!PRESET_N)
                spi_mode_o <=  spi_run;
                else
                spi_mode_o <= NEXT_MODE;
                end

        // COMBINATIONAL BLOCK FOR SPI FSM

        always@(*)
                begin
                NEXT_MODE <= spi_run;
                case(spi_mode_o)
                spi_run :
                          begin
                          if(!spe)
                          NEXT_MODE <= spi_wait;
                          else
                          NEXT_MODE <= spi_run;
                          end

                spi_wait :
                          begin
                          if(!spe && !spiswai_o)
                          NEXT_MODE <= spi_wait;
                          else if(!spe && spiswai_o)
                          NEXT_MODE <= spi_stop;
                          else
                          NEXT_MODE <= spi_run;
                          end
                spi_stop :
                          begin
                          if(!spe && spiswai_o)
                          NEXT_MODE <= spi_stop;
                          else if(!spe && !spiswai_o)
                          NEXT_MODE <= spi_wait;
                          else
                          NEXT_MODE <=spi_run;
                          end
                endcase

        end


//assign PREADY_o = (NEXTSTATE == ENABLE);
assign PREADY_o = (STATE == ENABLE);
//      Write PSLVERR part
assign PSLVERR_o = (!tip_i) & (STATE == ENABLE);


//write enable part
always@(*)
        begin
        if((STATE == ENABLE) && PWRITE_i)
                wr_enb = 1'b1;
        else
                wr_enb = 1'b0;
        end



// read enable part
always@(*)
        begin
        if((STATE == ENABLE) && !PWRITE_i)
                rd_enb = 1'b1;
        else
                rd_enb = 1'b0;
        end
always@(posedge PCLK,negedge PRESET_N)
        begin
        if(!PRESET_N)
        begin
                SPI_CR_1 <= 8'b00000100;
                SPI_CR_2 <= 8'b00000000;
                SPI_SR =  8'b00100000;
                SPI_BR <= 8'b00000000;
        end
       
        else if(wr_enb)
                begin
                case(PADDR_i)
                3'b000:SPI_CR_1 = PWDATA_i;
                3'b001:SPI_CR_2 = PWDATA_i & 8'b00011011;
                3'b010:SPI_BR = PWDATA_i  & 8'b01110111;
                default:begin
                        SPI_CR_1 = SPI_CR_1;
                        SPI_CR_2 = SPI_CR_2;
                        SPI_BR = SPI_BR;
                        end
                endcase
                end
        else
                begin
                SPI_CR_1 = SPI_CR_1;
                SPI_CR_2 = SPI_CR_2;
                SPI_BR = SPI_BR;
                end
        end
/*always@(posedge PCLK,negedge PRESET_N)
        begin
        if(!PRESET_N)
                begin
                PRDATA_o = 0;
                end
        else if(rd_enb)
                begin
                case(PADDR_i)
                3'b000:PRDATA_o = SPI_CR_1;
                3'b001:PRDATA_o = SPI_CR_2;
                3'b010:PRDATA_o = SPI_BR;
                3'b011:PRDATA_o = SPI_SR;
                3'b101:PRDATA_o = SPI_DR;
                default : PRDATA_o = PRDATA_o;
                endcase

                end
        else
                begin
                PRDATA_o = PRDATA_o;
                end
        end*/
        
        always@(*)
        begin
        if(!rd_enb)
                begin
                PRDATA_o = 0;
                end
        else if(rd_enb)
                begin
                case(PADDR_i)
                3'b000:PRDATA_o = SPI_CR_1;
                3'b001:PRDATA_o = SPI_CR_2;
                3'b010:PRDATA_o = SPI_BR;
                3'b011:PRDATA_o = SPI_SR;
                3'b101:PRDATA_o = SPI_DR;
                default : PRDATA_o = PRDATA_o;
                endcase

                end
        else
                begin
                PRDATA_o = PRDATA_o;
                end
        end
// CONTROL REGISTER 1 BIT ASSIGNMENT
assign mstr_o = SPI_CR_1[4];
assign cpol_o = SPI_CR_1[3];
assign cpha_o = SPI_CR_1[2];
assign lsbfe_o = SPI_CR_1[0];
assign spie  =  SPI_CR_1[7];
assign spe = SPI_CR_1[6];
assign sptie = SPI_CR_1[5];
assign ssoe = SPI_CR_1[1];

// CONTROL REGISTER 2 BIT ASSIGNMENT
assign spiswai_o = SPI_CR_2[1];
assign modfen = SPI_CR_2[4];

// BAUDRATE REGISTER BIT ASSIGNMENT
assign sppr_o[2] = SPI_BR[6];
assign sppr_o[1] = SPI_BR[5];
assign sppr_o[0] = SPI_BR[4];

assign spr_o[2] = SPI_BR[2];
assign spr_o[1] = SPI_BR[1];
assign spr_o[0] = SPI_BR[0];


// write modf logic later// STATUS REGISTER ASSIGNMENT
assign modf = ((~ss_i) & (mstr_o) & (modfen) & (ssoe));

// SPI INTERRUPT REQUEST ASSIGNMENT
assign spi_interrupt_request_o = (!spie & !sptie)?1'b0:
                                 (spe & !sptie)?(spif | modf):
                                 (!spie & sptie)?(sptef):(spif|modf|sptef);

// STATUS REGISTER ASSIGNMENT
assign sptef = (SPI_DR == 0)?1'b1:1'b0;
assign spif = (SPI_DR !== 0)?1'b1:1'b0;

always@(*)
begin
SPI_SR[7] = spif;
SPI_SR[5] = sptef;
SPI_SR[4] = modf;
end

always@(posedge PCLK,negedge PRESET_N)
        begin
        if(!PRESET_N)
                send_data_o <= 0;

        else
                begin
                       // if(wr_enb)
                        //send_data_o <= send_data_o;

                        //else
                              //  begin
                                if((SPI_DR == PWDATA_i) && (SPI_DR!=miso_data_i) && ((spi_mode_o == spi_run) ||(spi_mode_o == spi_wait)) )
                                begin
                                    $display("Send data set to 1");
                                        send_data_o <= 1'b1;       
                                end
                             

                                else
                                        begin
                                                //if((spi_mode_o == spi_run) &&(spi_mode_o == spi_wait) && (receive_data_i== 1'b1))
                                                  //      send_data_o <= 1'b0;
                                                //else
                                                        send_data_o <= 1'b0;
                                        end
                end
                //end



        end


always@(posedge PCLK,negedge PRESET_N)
        begin
        if(!PRESET_N)
	                mosi_data_o <= 0;

        else
                begin
                        //if(!wr_enb)

                                //begin
                                        if((SPI_DR == PWDATA_i) && (SPI_DR!==miso_data_i) && ((spi_mode_o == spi_run)||(spi_mode_o == spi_wait)) )
                                                 mosi_data_o <= SPI_DR;
                                        else
                                                 mosi_data_o <= mosi_data_o;
                end
        end


        //end



always@(posedge PCLK,negedge PRESET_N)
        begin
                if(!PRESET_N)
                        begin
                        SPI_DR <= 0;

               /* SPI_CR_1 =8'b00000100;
                SPI_CR_2 =8'b00000000;
                SPI_BR =  8'b00000000;
                SPI_SR =  8'b00100000;
                SPI_DR =  8'b00000000;*/
                //PRDATA_o = 0;
		
                end
                else
                        begin
                        if(wr_enb)
                                begin
				 if(PADDR_i == 3'b101)
                                        SPI_DR <= PWDATA_i;
                                else
                                        SPI_DR <= SPI_DR;
                                end
                       // else
                                //begin
                                /*if(SPI_DR == PWDATA_i && SPI_DR !== miso_data_i && (spi_mode_o == spi_run || spi_mode_o == spi_wait))

                                        SPI_DR <= 0;*/
                        else
                                begin
                                        if( ( ( spi_mode_o == spi_run ) || ( spi_mode_o == spi_wait ) ) && ( SPI_DR != miso_data_i ) && ( SPI_DR == PWDATA_i ) )
  			                        begin
  				                        SPI_DR <= 8'b0000_0000; 
  			                        end

                                        else
                                                begin
                                        if((spi_mode_o == spi_run || spi_mode_o == spi_wait) && (receive_data_i == 1))
                                                SPI_DR <= miso_data_i;
                                        else
                                                SPI_DR <= SPI_DR;
                                                 end
                                end
                        end
        end


endmodule

