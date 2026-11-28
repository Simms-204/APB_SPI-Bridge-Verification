/************************************************************************************************************************************************************************
File name = SPI_agent.sv


Author name = Simhadri M H


version = 11

************************************************************************************************************************************************************************/
class SPI_agent extends uvm_agent;
	
	`uvm_component_utils(SPI_agent)
	
	SPI_driver spi_drv;	// Creating driver object inside APB-agent
	
	SPI_monitor spi_mon;	// Creating monitor object inside APB-agent
	
	SPI_sequencer spi_seqrh;		// Create sequencer object later
				
	SPI_agent_config spi_cfg;			// Create agent configuration object later
		
	extern function new(string name = "SPI_agent", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	
endclass

	function SPI_agent :: new (string name = "SPI_agent", uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	function void SPI_agent :: build_phase (uvm_phase phase);
		super.build_phase(phase);
		`uvm_info(get_type_name(), "SPI_AGENT BUILT",UVM_MEDIUM)
		
		spi_mon =  SPI_monitor::type_id::create("spi_mon", this); 	// creating monitor object
		
		if(!uvm_config_db #(SPI_agent_config):: get (this,"","SPI_agent_config",spi_cfg))	// write the proper agent configuration file get
			`uvm_fatal("SPI_agent","Not able to get the agent configuration check if set or not")
			
			if(spi_cfg.is_active == UVM_ACTIVE) // fill the correct configuration class handle later
			begin
				spi_drv = SPI_driver :: type_id :: create("spi_drv", this);
				spi_seqrh = SPI_sequencer :: type_id :: create ("spi_seqrh", this);// create object for sequencer later
			end
	endfunction
	
	function void SPI_agent :: connect_phase (uvm_phase phase);
		if(spi_cfg.is_active == UVM_ACTIVE) // fill the correct configuration class handle later
		spi_drv.seq_item_port.connect(spi_seqrh.seq_item_export);//fill it with proper sequencer handle
	endfunction
	
	
