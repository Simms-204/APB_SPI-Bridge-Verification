/************************************************************************************************************************************************************************
File name = SPI_sequencer.sv


Author name = Simhadri M H


version = 10

************************************************************************************************************************************************************************/

class SPI_sequencer extends uvm_sequencer #(SPI_txn); 	// write the parameterized transaction class in this

	`uvm_component_utils(SPI_sequencer)
	
	extern function new (string name = "SPI_sequencer", uvm_component parent);
	
endclass

	function SPI_sequencer :: new (string name = "SPI_sequencer", uvm_component parent);
		super.new(name, parent);
	endfunction
	
