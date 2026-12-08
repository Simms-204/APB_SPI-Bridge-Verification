/************************************************************************************************************************************************************************
File name = APB_monitor.sv


Author name = Simhadri M H


version = 4

************************************************************************************************************************************************************************/
class APB_monitor extends uvm_monitor;

	`uvm_component_utils(APB_monitor)

	virtual APB_interface.MON_MP vif;	// create a handle for virtual interface here for APB_interface class
	
	APB_agent_config apb_cfg;

	APB_txn txn; // Object for monitoring the APB_txn coming from the interface

	uvm_analysis_port #(APB_txn) apb_mon_port; // analysis port for APB_monitor
	
	extern function new(string name = "APB_monitor", uvm_component parent);
	
	extern function void build_phase(uvm_phase phase);
	
	extern function void connect_phase(uvm_phase phase);
	
	extern task run_phase(uvm_phase phase);
	
	extern task collect_data();
	
endclass



	function APB_monitor :: new (string name = "APB_monitor", uvm_component parent);

		super.new(name,parent);

		apb_mon_port = new("apb_mon_port",this); // creating analysis port for APB_monitor

	endfunction 
	
	
	
	function void APB_monitor :: build_phase (uvm_phase phase);

		super.build_phase(phase);
		
		`uvm_info(get_type_name(), "APB_MONITOR BUILT",UVM_MEDIUM)
		
		if(!uvm_config_db #(APB_agent_config):: get (this, "", "APB_agent_config", apb_cfg))	// write the proper agent configuration file get
		
			begin

				`uvm_fatal("APB_driver","Not able to get the agent configuration check if set or not")

			end

	endfunction
	
	
	
	
	function void APB_monitor :: connect_phase(uvm_phase phase); 
	
		super.connect_phase(phase);		//actually there is no super.connect_phase necessary here
		
		vif = apb_cfg.vif; 	// give the name of the configuration file object here
		
	endfunction
	
	
	
	task APB_monitor :: run_phase (uvm_phase phase);
	
		super.run_phase(phase);
	
		forever

			begin

				`uvm_info(get_type_name(), "APB_MONITOR RUNNING",UVM_MEDIUM)

				collect_data();

			end
			
	endtask
	
	
	
	task APB_monitor :: collect_data ();
		
		txn = APB_txn :: type_id :: create ("txn");

		`uvm_info(get_type_name(), "APB_MONITOR COLLECTING DATA",UVM_LOW)

		@(vif.mon_cb); // : the new call waits for edge N+1, so the transfer is handled once and time advances.
		
		`uvm_info("DBG", "passed @(mon_cb)", UVM_LOW)
	
		wait(vif.mon_cb.PSEL_I && vif.mon_cb.PENABLE_I && vif.mon_cb.PREADY_O)
		
		
		/*do	// : the new call waits for edge N+1, so the transfer is handled once and time advances.
		
		begin
		
			@(vif.mon_cb);
		
			`uvm_info("DBG", "passed @(mon_cb)", UVM_LOW)
			
		end
	
		while(!(vif.mon_cb.PSEL_I && vif.mon_cb.PENABLE_I && vif.mon_cb.PREADY_O));*/
		
		
		`uvm_info("DBG", "passed wait", UVM_LOW)
		
		txn.PRESET_N = vif.mon_cb.PRESET_N;
		
		txn.PWRITE_I = vif.mon_cb.PWRITE_I;
		
		txn.PADDR_I  = vif.mon_cb.PADDR_I;
		
		txn.PSEL_I    = vif.mon_cb.PSEL_I;
		
		txn.PENABLE_I = vif.mon_cb.PENABLE_I;

		txn.PREADY_O = vif.mon_cb.PREADY_O;

		if(vif.mon_cb.PWRITE_I)

			begin
		
				txn.PWDATA_I  = vif.mon_cb.PWDATA_I;

			end
		
		else

			begin
	
			txn.PRDATA_O  = vif.mon_cb.PRDATA_O;

			end

		`uvm_info(get_type_name(),$sformatf("the transaction which is monitored is as follows %s",txn.sprint()),UVM_LOW)
		
		//while (vif.mon_cb.PSEL_I && vif.mon_cb.PENABLE_I) @(vif.mon_cb);

		apb_mon_port.write(txn);
		
		wait(!(vif.mon_cb.PSEL_I && vif.mon_cb.PENABLE_I));

	endtask
		
