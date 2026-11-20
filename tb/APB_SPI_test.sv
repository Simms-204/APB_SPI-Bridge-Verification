/************************************************************************************************************************************************************************
File name = APB_SPI_test.sv


Author name = Simhadri M H


version = 16

************************************************************************************************************************************************************************/

class APB_SPI_test extends uvm_test;

	`uvm_component_utils(APB_SPI_test)
	
	APB_SPI_ENV envh;	//Declared handle of environment class
	
	APB_SPI_ENV_config apb_spi_env_config; 	// Declared the APB_SPI_ENV_config class handle
	
	APB_agent_config apb_cfg; 		//Declared the apb configuration class handle
	
	SPI_agent_config spi_cfg;		//Declared the spi configuration class handle
	
	bit has_apbagent = 1;		// has_apbagent
	
	bit has_spiagent = 1;			// has_spiagent
	
	bit has_virtualsequencer = 1;
	
	extern function new (string name = "APB_SPI_test", uvm_component parent);
	
	extern function void build_phase (uvm_phase phase);
	
	extern function config_protocol();
	
	extern virtual function void end_of_elaboration_phase(uvm_phase phase);
	
endclass

function APB_SPI_test :: new (string name = "APB_SPI_test",uvm_component parent);
	
		super.new(name,parent);
	
endfunction


function void APB_SPI_test :: build_phase (uvm_phase phase);
	super.build_phase(phase);
	
	
	apb_spi_env_config = APB_SPI_ENV_config :: type_id :: create ("apb_spi_env_config");
	
	spi_cfg = SPI_agent_config :: type_id :: create ("spi_cfg");
	
	apb_cfg = APB_agent_config :: type_id :: create ("apb_cfg");
	
	config_protocol();
	
	
	
	envh = APB_SPI_ENV :: type_id :: create ("envh",this);
	
endfunction


function APB_SPI_test :: config_protocol();
	if(has_apbagent)
		begin
		apb_cfg.is_active = UVM_ACTIVE;
		
		if(!uvm_config_db #(virtual APB_interface):: get (this,"","APB_interface",apb_cfg.vif))
			`uvm_fatal("APB_SPI_test's apb_cfg","couldn't get the virtual interface to apb_cfg's interface")
			
		apb_spi_env_config.apb_cfg = apb_cfg;
		
		end
		
	if(has_spiagent)
		
		begin
		
		spi_cfg.is_active = UVM_ACTIVE;
		
		if(!uvm_config_db #(virtual SPI_interface):: get (this,"","SPI_interface",spi_cfg.vif))
			`uvm_fatal("APB_SPI_test's spi_cfg","couldn't get the virtual interface to spi_cfg's interface")
			
		apb_spi_env_config.spi_cfg = spi_cfg;
		
		end
		
		apb_spi_env_config.has_apbagent = has_apbagent;
  		apb_spi_env_config.has_spiagent = has_spiagent;
  		apb_spi_env_config.has_virtualsequencer = has_virtualsequencer;
		
		uvm_config_db #(APB_SPI_ENV_config) :: set (this,"*","APB_SPI_ENV_config",apb_spi_env_config);
endfunction

function void APB_SPI_test::end_of_elaboration_phase(uvm_phase phase);
  		super.end_of_elaboration_phase(phase);
 
 		 uvm_top.print_topology();
 		 
endfunction : end_of_elaboration_phase
		
	
	
	
