/************************************************************************************************************************************************************************
File name = SPI_driver.sv


Author name = Simhadri M H


version = 8

************************************************************************************************************************************************************************/

class SPI_driver extends uvm_driver#(SPI_txn);
	
	`uvm_component_utils(SPI_driver)
	virtual SPI_interface vif;			// create a handle for virtual interface here for SPI_interface class
	
	SPI_agent_config spi_cfg;			// Declaring handle for agent configuration
	
	
	extern function new(string name = "SPI_driver", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	
endclass

	function SPI_driver :: new (string name = "SPI_driver", uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	function void SPI_driver :: build_phase (uvm_phase phase);
		super.build_phase(phase);
		`uvm_info(get_type_name(), "SPI_DRIVER BUILT",UVM_MEDIUM)
		if(!uvm_config_db #(SPI_agent_config):: get (this,"","SPI_agent_config",spi_cfg))	// write the proper agent configuration file get
			`uvm_fatal("SPI_driver","Not able to get the agent configuration check if set or not")
	endfunction
	
	function void SPI_driver :: connect_phase(uvm_phase phase); 
		super.connect_phase(phase); //actually there is no super.connect_phase necessary here
		vif = spi_cfg.vif ;	// give the name of the configuration file object here
	endfunction
	
	task SPI_driver :: run_phase(uvm_phase phase);
	#100;
	endtask
