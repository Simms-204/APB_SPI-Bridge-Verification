/************************************************************************************************************************************************************************
File name = APB_agent_config.sv


Author name = Simhadri M H


version = 8

************************************************************************************************************************************************************************/

class APB_agent_config extends uvm_object;

	`uvm_object_utils(APB_agent_config)
	
	uvm_active_passive_enum is_active ;
	
	virtual APB_interface vif;
	
	extern function new (string name = "APB_agent_config");
	
endclass

function APB_agent_config :: new (string name = "APB_agent_config");	

	super.new(name);
	
endfunction

	
	
