interface APB_interface(input bit clk);

	logic PCLK;
	logic PRESET_N;
	logic [2:0] PADDR_I;
	logic PSEL_I;
	logic PENABLE_I;
	logic PWRITE_I;
	logic [7:0]PWDATA_I;
	logic [7:0]PRDATA_O;
	logic PREADY_O;
	logic PSLVERR_O;
	
	assign PCLK = clk;
	parameter INPUT_SKEW = 1;
	parameter OUTPUT_SKEW = 1;
	
	clocking drv_cb @(posedge clk);
		default input #(INPUT_SKEW) output #(OUTPUT_SKEW);
	//	output PCLK;
		output PRESET_N;
		output PADDR_I;
		output PSEL_I;
		output PENABLE_I;
		output PWRITE_I;
		output PWDATA_I;
		input PRDATA_O;
		input PREADY_O;
		input PSLVERR_O;
		
	endclocking
	
	clocking mon_cb @(posedge clk);
		default input #(INPUT_SKEW) output #(OUTPUT_SKEW);
		input PRDATA_O;
		input PREADY_O;
		input PSLVERR_O;
	//	input PCLK;
		input PRESET_N;
		input PADDR_I;
		input PSEL_I;
		input PENABLE_I;
		input PWRITE_I;
		input PWDATA_I;
	endclocking
	
	modport DRV_MP (clocking drv_cb);
	modport MON_MP (clocking mon_cb);
endinterface
