/************************************************************************************************************************************************************************
File name = APB_SPI_virtual_sequencer.sv


Author name = Simhadri M H


version = 13

************************************************************************************************************************************************************************/

class APB_SPI_virtual_sequencer extends uvm_sequencer #(uvm_sequence_item);

	`uvm_component_utils(APB_SPI_virtual_sequencer)
	
	APB_sequencer apb_seqrh;	// APB sequencer handle
	
	SPI_sequencer spi_seqrh;	// SPI sequencer handle
	
	APB_SPI_ENV_config apb_spi_env_cfg;				// declare handle fof APB_SPI_ENV_config here
	
	extern function new(string name = "APB_SPI_virtual_sequencer",uvm_component parent);
	
	extern function void build_phase(uvm_phase phase);
	
endclass

	function APB_SPI_virtual_sequencer :: new (string name = "APB_SPI_virtual_sequencer",uvm_component parent);
	
		super.new(name,parent);
		
	endfunction
	
	function void APB_SPI_virtual_sequencer::build_phase(uvm_phase phase);
	
		super.build_phase(phase);
		
		if(!uvm_config_db #(APB_SPI_ENV_config)::get(this,"","APB_SPI_ENV_config",apb_spi_env_cfg))
		
			`uvm_fatal("APB_SPI_virtual_sequecner","Not able to get the environment configuration object have you set it?")
			
			
			apb_seqrh = APB_sequencer :: type_id :: create ("apb_seqrh",this);
			
			spi_seqrh = SPI_sequencer :: type_id :: create ("spi_seqrh",this);
			
	endfunction
	
	
	
