/************************************************************************************************************************************************************************
File name = APB_driver.s


Author name = Simhadri M H


version = 3

************************************************************************************************************************************************************************/

class APB_driver extends uvm_driver#(APB_txn);
	
	`uvm_component_utils(APB_driver)
	virtual APB_interface vif;			// create a handle for virtual interface here for APB_interface class
	
	APB_agent_config apb_cfg;			// Declaring handle for agent configuration
	
	
	extern function new(string name = "APB_driver", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	
endclass

	function APB_driver :: new (string name = "APB_driver", uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	function void APB_driver :: build_phase (uvm_phase phase);
		super.build_phase(phase);
		`uvm_info(get_type_name(), "APB_DRIVER BUILT",UVM_MEDIUM)
		if(!uvm_config_db #(APB_agent_config):: get (this,"","APB_agent_config",apb_cfg))	// write the proper agent configuration file get
			`uvm_fatal("APB_driver","Not able to get the agent configuration check if set or not")
	endfunction
	
	function void APB_driver :: connect_phase(uvm_phase phase); 
		super.connect_phase(phase); //actually there is no super.connect_phase necessary here
		vif = apb_cfg.vif ;	// give the name of the configuration file object here
	endfunction
	
	task APB_driver :: run_phase(uvm_phase phase);
	#100;
	endtask
