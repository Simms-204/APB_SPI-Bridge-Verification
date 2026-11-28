/************************************************************************************************************************************************************************
File name = APB_SPI_ENV.sv


Author name = Simhadri M H


version = 15

************************************************************************************************************************************************************************/

class APB_SPI_ENV extends uvm_env;

	`uvm_component_utils(APB_SPI_ENV)
	
	APB_SPI_virtual_sequencer apb_spi_vir_seqrh;	// Handle of APB_SPI_virtual_sequencer
	
	APB_agent apb_agent;				// Handle of APB_agent
	
	SPI_agent spi_agent;				// Handle of SPI_agent
	
	APB_SPI_ENV_config apb_spi_env_config;		// Handle of APB_SPI_ENV_config
	
	APB_SPI_scoreboard sb;					// Declare the handle of scoreboard
	
	
	extern function new (string name = "APB_SPI_ENV", uvm_component parent);
	
	extern function void build_phase (uvm_phase phase);
	
	extern function void connect_phase (uvm_phase phase);
	
endclass

	function APB_SPI_ENV :: new (string name = "APB_SPI_ENV", uvm_component parent);
		
		super.new(name, parent);
		
	endfunction
	
	
	
	
	function void APB_SPI_ENV :: build_phase (uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db #(APB_SPI_ENV_config) :: get (this,"","APB_SPI_ENV_config",apb_spi_env_config))
		
			`uvm_fatal("APB_SPI_ENV","Not able to get the Environment configuration object .Check if it is set or not")
			
		if(apb_spi_env_config.has_apbagent)
		
			begin
			
			uvm_config_db #(APB_agent_config) :: set (this,"*","APB_agent_config", apb_spi_env_config.apb_cfg);
			
			apb_agent = APB_agent :: type_id :: create ("apb_agent",this);
			
			end
			
		if(apb_spi_env_config.has_spiagent)
		
			begin
			
			uvm_config_db #(SPI_agent_config) :: set (this,"*","SPI_agent_config",apb_spi_env_config.spi_cfg);
			
			spi_agent = SPI_agent :: type_id :: create ("spi_agent",this);
			
			end
		
		if(apb_spi_env_config.has_virtualsequencer)
			
			begin
			
			apb_spi_vir_seqrh = APB_SPI_virtual_sequencer :: type_id :: create ("apb_spi_vir_seqrh",this);
			
			end	
		// After addi scoreboard create the object for scoreboard by first checking for has_scoreboard
		if(apb_spi_env_config.has_scoreboard)

			begin
				
			sb = APB_SPI_scoreboard :: type_id :: create ("sb",this);

			end
	endfunction
	
	
	function void APB_SPI_ENV :: connect_phase (uvm_phase phase);
		
			if(apb_spi_env_config.has_apbagent)
			
				apb_spi_vir_seqrh.apb_seqrh = apb_agent.apb_seqrh;
				
			if(apb_spi_env_config.has_spiagent)
			
				apb_spi_vir_seqrh.spi_seqrh = spi_agent.spi_seqrh;
				
				
				// After adding scoreboard connect the scorebpard to the monitors of apb_agent and spi_agent
			if(apb_spi_env_config.has_scoreboard)

				begin
					
					apb_agent.apb_mon.apb_mon_port.connect(sb.APB_fifo.analysis_export);

					spi_agent.spi_mon.monitor_port.connect(sb.SPI_fifo.analysis_export);

				end		
	endfunction
		
		
		
		
		
