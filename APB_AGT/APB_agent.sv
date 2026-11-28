/************************************************************************************************************************************************************************
File name = APB_agent.sv


Author name = Simhadri M H


version = 5

************************************************************************************************************************************************************************/
class APB_agent extends uvm_agent;
	
	`uvm_component_utils(APB_agent)
	
	APB_driver apb_drv;	// Creating driver object inside APB-agent
	
	APB_monitor apb_mon;	// Creating monitor object inside APB-agent
	
	APB_sequencer apb_seqrh;		// Create sequencer object later
				
	APB_agent_config apb_cfg;			// Create agent configuration object later
		
	extern function new(string name = "APB_agent", uvm_component parent);

	extern function void build_phase(uvm_phase phase);

	extern function void connect_phase(uvm_phase phase);

	
endclass


	function APB_agent :: new (string name = "APB_agent", uvm_component parent);

		super.new(name,parent);

	endfunction 


	
	function void APB_agent :: build_phase (uvm_phase phase);

		super.build_phase(phase);

		`uvm_info(get_type_name(), "APB_AGENT BUILT",UVM_MEDIUM)
		
		apb_mon =  APB_monitor :: type_id ::create("apb_mon", this); 	// creating monitor object
		
		if(!uvm_config_db #(APB_agent_config):: get (this,"","APB_agent_config",apb_cfg))	// write the proper agent configuration file get

			`uvm_fatal("APB_agent","Not able to get the agent configuration check if set or not")
			
			if(apb_cfg.is_active == UVM_ACTIVE) // fill the correct configuration class handle later

			begin

				apb_drv = APB_driver :: type_id ::create("apb_drv", this);

				apb_seqrh = APB_sequencer :: type_id :: create ("apb_seqrh", this);// create object for sequencer later

			end
	endfunction
	
	function void APB_agent :: connect_phase (uvm_phase phase);

		if(apb_cfg.is_active == UVM_ACTIVE) // fill the correct configuration class handle later

			begin
		
				apb_drv.seq_item_port.connect(apb_seqrh.seq_item_export);//fill it with proper sequencer handle

			end

	endfunction
	
	
