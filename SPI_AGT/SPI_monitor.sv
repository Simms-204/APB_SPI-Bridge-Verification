/************************************************************************************************************************************************************************
File name = SPI_monitor.sv


Author name = Simhadri M H


version = 9

************************************************************************************************************************************************************************/
class SPI_monitor extends uvm_monitor;

	`uvm_component_utils(SPI_monitor)
	virtual SPI_interface vif;	// create a handle for virtual interface here for SPI_interface class
	
	SPI_agent_config spi_cfg;
	
	extern function new(string name = "SPI_monitor", uvm_component parent);
	
	extern function void build_phase(uvm_phase phase);
	
	extern function void connect_phase(uvm_phase phase);
	
	extern task run_phase(uvm_phase phase);
	
	extern task collect_data();
	
endclass

	function SPI_monitor :: new (string name = "SPI_monitor", uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	
	
	function void SPI_monitor :: build_phase (uvm_phase phase);
		super.build_phase(phase);
		
		`uvm_info(get_type_name(), "SPI_MONITOR BUILT",UVM_MEDIUM)
		
		if(!uvm_config_db #(SPI_agent_config):: get (this, "", "SPI_agent_config", spi_cfg))	// write the proper agent configuration file get
			`uvm_fatal("SPI_driver","Not able to get the agent configuration check if set or not")
			
	endfunction
	
	
	
	
	function void SPI_monitor :: connect_phase(uvm_phase phase); 
	
		super.connect_phase(phase);		//actually there is no super.connect_phase necessary here
		
		vif = spi_cfg.vif; 	// give the name of the configuration file object here
		
	endfunction
	
	
	
	task SPI_monitor :: run_phase (uvm_phase phase);
	
		forever
			collect_data();
			
	endtask
	
	
	
	task SPI_monitor :: collect_data ();
	
		#100;
		
	endtask
		
