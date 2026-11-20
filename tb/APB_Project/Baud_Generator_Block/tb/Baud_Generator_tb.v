module Baud_Generator_tb();
	reg pclk,preset_n;reg [1:0]spi_mode_i;reg spiswai;
	reg [2:0]sppr_i;reg[2:0]spr_i;
	reg cpol,cphase,ss_i;
	wire sclk,miso_receive_sclk_o,miso_receive_sclk0_o,mosi_send_sclk_o,mosi_send_sclk0_o;

Baud_Generator DUT (pclk,preset_n,spi_mode_i,spiswai,sppr_i,spr_i,cpol,cphase,ss_i,sclk,miso_receive_sclk_o,miso_receive_sclk0_o,mosi_send_sclk_o,mosi_send_sclk0_o);

always
	begin
	pclk = 1'b1;
	#5;
	pclk = ~pclk;
	#5;
	end

task rst_dut;
	begin
	@(negedge pclk)
	preset_n = 1'b0;
	@(negedge pclk)
	preset_n = 1'b1;
	end
	endtask

initial
	begin
	cpol = 0;
	rst_dut;
	spi_mode_i = 2'b00;
	spiswai = 1'b0;
	sppr_i = 0;
	spr_i = 1;
	ss_i = 0;
	cpol = 0;
	cphase = 0;
	#100;

	spi_mode_i = 2'b01;
	spiswai = 1'b0;
	sppr_i = 0;
	spr_i = 1;
	ss_i = 0;
	cpol = 0;
	cphase = 1;
	#100;
	
	spi_mode_i = 2'b00;
	spiswai = 1'b0;
	sppr_i = 1;
	spr_i = 1;
	ss_i = 0;
	cpol = 1;
	cphase = 0;
	#300;

	spi_mode_i = 2'b00;
	spiswai = 1'b0;
	spr_i = 2;
	sppr_i = 1;
	ss_i = 0;
	cpol = 1;
	cphase = 1;
	#600;
	
	$finish;

end
endmodule

	