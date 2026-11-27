module top;// yeyy ninnakkan
	
	import uvm_pkg::*;
	import APB_SPI_pkg::*;
	
	// add aadd another import statement for adding other testbench files
	
	bit clk;
	
	always #5 clk = ~clk;
	
	APB_interface APB_if (clk);
	
	SPI_interface SPI_if (clk);
	
	spi_core DUT(.PCLK(clk), .PRESETn(APB_if.PRESET_N), .PADDR(APB_if.PADDR_I), .PWRITE(APB_if.PWRITE_I), .PSEL(APB_if.PSEL_I), 
	.PENABLE(APB_if.PENABLE_I), .PSLVERR(APB_if.PSLVERR_O),
			.PREADY(APB_if.PREADY_O), .PWDATA(APB_if.PWDATA_I), .PRDATA(APB_if.PRDATA_O), .miso(SPI_if.miso_o), .ss(SPI_if.ss_i), .sclk(SPI_if.sclk),
			 .spi_interrupt_request(SPI_if.spi_intr_rqst_i), .mosi(SPI_if.mosi_i));


	initial
		begin
			uvm_config_db #(virtual APB_interface) :: set(null,"*","APB_interface",APB_if);
			uvm_config_db #(virtual SPI_interface) :: set(null,"*","SPI_interface",SPI_if);
			run_test("APB_SPI_test");
		end
		
endmodule
