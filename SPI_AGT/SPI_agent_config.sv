/************************************************************************************************************************************************************************
File name = SPI_agent_config.sv


Author name = Simhadri M H


version = 13

************************************************************************************************************************************************************************/

class SPI_agent_config extends uvm_object;

	`uvm_object_utils(SPI_agent_config)
	
	uvm_active_passive_enum is_active ;
	
	virtual SPI_interface vif;
	
	extern function new (string name = "SPI_agent_config");
	
endclass

function SPI_agent_config :: new (string name = "SPI_agent_config");	
	super.new(name);
endfunction

	
	
