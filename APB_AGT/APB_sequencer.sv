/************************************************************************************************************************************************************************
File name = APB_sequencer.sv


Author name = Simhadri M H


version = 6

************************************************************************************************************************************************************************/

class APB_sequencer extends uvm_sequencer #(APB_txn); 	// write the parameterized transaction class in this

	`uvm_component_utils(APB_sequencer)
	
	extern function new (string name = "APB_sequencer", uvm_component parent);
	
endclass

	function APB_sequencer :: new (string name = "APB_sequencer", uvm_component parent);

		super.new(name, parent);
		
	endfunction
	
