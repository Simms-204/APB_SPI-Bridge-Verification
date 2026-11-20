module SPI_APB_SLAVE_TB();
                         reg PCLK;
                         reg PRESET_N;
                         reg [2:0]PADDR_i;
                         reg PWRITE_i;
                         reg PSEL_i;
                         reg PENABLE_i;
                         reg [7:0]PWDATA_i;
                         reg ss_i;
                         reg [7:0]miso_data_i;
                         reg receive_data_i;
                         reg tip_i;

                         wire [7:0]PRDATA_o;
                         wire mstr_o;
                         wire cpol_o;
                         wire cpha_o;
                         wire lsbfe_o;
                         wire spiswai_o;
                         wire [2:0]sppr_o;
                         wire [2:0]spr_o;
                         wire spi_interrupt_request_o;
                         wire PREADY_o;
                         wire PSLVERR_o;
                         wire send_data_o;
                         wire mosi_data_o;
                         wire spi_mode_o;

SPI_APB_SLAVE DUT(       PCLK,
                         PRESET_N,
                         PADDR_i,
                         PWRITE_i,
                         PSEL_i,
                         PENABLE_i,
                         PWDATA_i,
                         ss_i,
                         miso_data_i,
                         receive_data_i,
                         tip_i,
                         PRDATA_o,
                         mstr_o,
                         cpol_o,
                         cpha_o,
                         lsbfe_o,
                         spiswai_o,
                         sppr_o,
                         spr_o,
                         spi_interrupt_request_o,
                         PREADY_o,
                         PSLVERR_o,
                         send_data_o,
                         mosi_data_o,
                         spi_mode_o
                        );



always
        begin
        PCLK = 1'b1;
        forever #5 PCLK = ~PCLK;
        end


task rst_dut();
begin
@(negedge PCLK)
PRESET_N = 1'b0;
@(negedge PCLK)
PRESET_N = 1'b1;
end
endtask



task write_operation(input [2:0] address,[7:0]in_put_data);
        begin
        @(negedge PCLK)
        begin
        PSEL_i = 1'b1;
        PWRITE_i = 1'b1;
        PENABLE_i = 1'b0;
        PADDR_i = address;
        PWDATA_i = in_put_data;
        end
        @(negedge PCLK)
        PENABLE_i = 1'b1;
        @(negedge PCLK)
        PENABLE_i = 1'b0;
        end
endtask


task read_operation(input [2:0]address);
        begin
        @(negedge PCLK)
        begin
        PADDR_i = address;
        PWRITE_i = 1'b0;
        PSEL_i = 1'b1;
        end
        @(negedge PCLK)
        PENABLE_i = 1'b1;
        @(negedge PCLK)
        PENABLE_i = 1'b0;

        end
endtask

initial
        begin
        rst_dut;
        ss_i = 0;
        tip_i = 1;
 	write_operation(3'b000,8'b11011101);
        #10;
        write_operation(3'b001,8'b11111111);
        #10;
	write_operation(3'b010,8'b11111111);
	#10
	write_operation(3'b101,8'b11010111);
	#10;
	write_operation(3'b000,8'b10011101);
	#10;
	write_operation(3'b001,8'b00011011);
	#40;
	
        $finish;
        end
endmodule


