interface SPI_interface(input bit clk);
	logic mosi_i;
	logic miso_o;
	logic ss_i;
	logic sclk;
	logic spi_intr_rqst_i;
	parameter INPUT_SKEW = 1;
	parameter OUTPUT_SKEW = 1;
	
	
	clocking drv_cb @(posedge clk);
		default input #(INPUT_SKEW) output #(OUTPUT_SKEW);
		input mosi_i;
		input ss_i;
		input sclk;
		input spi_intr_rqst_i;
		output miso_o;
	endclocking
	
	clocking mon_cb @(posedge clk);
		default input #(INPUT_SKEW) output #(OUTPUT_SKEW);
		input mosi_i;
		input miso_o;
		input ss_i;
		input spi_intr_rqst_i;
		input sclk;
	endclocking
	
	modport DRV_MP (clocking drv_cb);
	modport MON_MP (clocking mon_cb);
endinterface
	
