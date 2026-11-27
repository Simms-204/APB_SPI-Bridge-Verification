/************************************************************************************************************************************************************************
File name = APB_SPI_ENV_config.sv


Author name = Simhadri M H


version = 14

************************************************************************************************************************************************************************/


class APB_SPI_ENV_config extends uvm_object;

	`uvm_object_utils(APB_SPI_ENV_config)
	
	
	bit has_scoreboard;
	
	bit has_apbagent;
	
	bit has_spiagent;
	
	bit has_virtualsequencer;
	
	bit [7:0] ctrl; // given in the test and taken by the apb sequence to set the first register
	APB_agent_config apb_cfg;
	
	SPI_agent_config spi_cfg;
	
		
	extern function new (string name = "APB_SPI_ENV_config");
	
endclass

	function APB_SPI_ENV_config :: new (string name = "APB_SPI_ENV_config");
		
		super.new(name);
		
	endfunction
	
	
	
