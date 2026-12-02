module top_module( input PCLK,
                   input PRESET_N,
                   input [2:0]PADDR_i,
                   input PWRITE_i,
                   input PSEL_i,
                   input PENABLE_i,
                   input [7:0]PWDATA_i,

                  // input ss_i,
                   //input send_data_i,
                   //input lsbfe_i,
                  // input cpha,
                   //input cpol,
                   //input [7:0]data_mosi,
                   input miso_i,
                  // input receive_data_i,
                  // input master_i,
                   // input for baudrate generation
                   //input [2:0]SPR,
                   //input [2:0]SPPR,
                   //input spiswai,
                   //input [1:0]spimode,

                   output mosi_o,
                   //output [7:0]data_miso_o,
                   output SCLK,
                   //output [11:0]baudratedivisor,
                   //output tip_o
                   output [7:0]PRDATA_o,
                   output spi_interrupt_request_o,
                   output PREADY_o,
                   output PSLVERR_o,
                   output ss_o

                   );


wire w1,w2,w3,w4,w6;/*misorclk = w1 misorrclk = w2 mosirclk = w3 mosirrclk = w4*/ // w6 = receive_data_o
wire tip_o;//tip_o signal
wire w7,w8,w9,w10,w11;/*mstr_o = w7,cpol_o = w8 cpha_o = w9 lsbfe_o = w10 spiswai_o = w11*/
wire [2:0]w12,w13;  /*sppr_o = [2:0]w12 ,spr_o = [2:0]w13*/
wire w14;// send_data_o = w14
wire[7:0]w15;//data_mosi ,mosi_data_o = w15
wire [1:0]w16;//wire 16 = spi_mode_o
wire [11:0]baudratedivisor;// baudrate divisor
wire [7:0]data_miso_o;//data_miso_o

/*Baud_Generator B1 (.ss(ss_o),
           .cpha(w9),
           .spiswai(w11),
           .spimode(w16),
           .cpol(w8),
           .pclock(PCLK),
           .rst(PRESET_N),
           .SPR(w13),
           .SPPR(w12),
           .SCLK(SCLK),
           .misorclk(w1),
           .misorrclk(w2),
           .mosirclk(w3),
           .mosirrclk(w4),
           .baudratedivisor(baudratedivisor));*/
Baud_Generator B1 (.pclk(PCLK),
           .preset_n(PRESET_N),
           .spi_mode_i(w16),
           .spiswai(w11),
           .sppr_i(w12),
           .spr_i(w13),
           .cpol(w8),
           .cphase(w9),
           .ss_i(ss_o),
           .sclk(SCLK),
           .miso_receive_sclk_o(w1),
           .miso_receive_sclk0_o(w2),
           .mosi_send_sclk_o(w3),
           .mosi_send_sclk0_o(w4),
           .Baudratedivisor(baudratedivisor));

SPI_Slave_select B3(
                .pclk(PCLK),
                .preset_n(PRESET_N),
                .master_i(w7),
                .send_data_i(w14),
                .spiswai_i(w11),
                .spi_mode_i(w16),
                .baudratedivisor(baudratedivisor),
                .ss_o(ss_o),
                .tip_o(tip_o),
                .receive_data_o(w6));

SPI_SHIFTER B2 (.PCLK(PCLK),
                .PRESET_N(PRESET_N),
                .ss_i(ss_o),
                .send_data_i(w14),
                .lsbfe_i(w10),
                .cpha(w9),
		        .cpol(w8),
                 .miso_receive_sclk_i(w1),
                 .miso_receive_sclk0_i(w2),
                 .mosi_send_sclk_i(w3),
                 .mosi_send_sclk0_i(w4),
                 .data_mosi(w15),
                 .miso_i(miso_i),
                 .receive_data_i(w6),
                 .mosi_o(mosi_o),
                 .data_miso_o(data_miso_o));

SPI_APB_SLAVE B4(.PCLK(PCLK),
                .PRESET_N(PRESET_N),
                .PADDR_i(PADDR_i),
                .PWRITE_i(PWRITE_i),
                .PSEL_i(PSEL_i),
                .PENABLE_i(PENABLE_i),
                .PWDATA_i(PWDATA_i),
                .ss_i(ss_o),
                .miso_data_i(data_miso_o),
                .receive_data_i(w6),
                .tip_i(tip_o),
                .PRDATA_o(PRDATA_o),
                .mstr_o(w7),
                .cpol_o(w8),
                .cpha_o(w9),
                .lsbfe_o(w10),
                .spiswai_o(w11),
                .sppr_o(w12),
                .spr_o(w13),
                .spi_interrupt_request_o(spi_interrupt_request_o),
                .PREADY_o(PREADY_o),
                .PSLVERR_o(PSLVERR_o),
                .send_data_o(w14),
                .mosi_data_o(w15),
                .spi_mode_o(w16));



endmodule

                                                 