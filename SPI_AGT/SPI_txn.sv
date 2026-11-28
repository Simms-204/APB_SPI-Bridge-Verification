/************************************************************************************************************************************************************************
File name = SPI_txn.sv


Author name = Simhadri M H


version = 12

************************************************************************************************************************************************************************/


class SPI_txn extends uvm_sequence_item;

	//`uvm_object_utils(APB_txn)
	
	bit [7:0] mosi_i;

	rand bit [7:0] miso_o;

	bit ss_i;

	bit sclk;
	
	bit spi_intr_rqst_i;
	
	`uvm_object_utils_begin(SPI_txn)

		`uvm_field_int(mosi_i,UVM_ALL_ON)

		`uvm_field_int(miso_o,UVM_ALL_ON)

		`uvm_field_int(ss_i,UVM_ALL_ON)

		`uvm_field_int(sclk,UVM_ALL_ON)

		`uvm_field_int(spi_intr_rqst_i,UVM_ALL_ON)
	
	`uvm_object_utils_end
	
	
	extern function new (string name = "SPI_txn");

endclass

	function SPI_txn :: new (string name = "SPI_txn");

		super.new(name);
		
	endfunction	
