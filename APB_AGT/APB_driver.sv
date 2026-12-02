/************************************************************************************************************************************************************************
File name = APB_driver.s


Author name = Simhadri M H


version = 3

************************************************************************************************************************************************************************/

class APB_driver extends uvm_driver#(APB_txn);
	
	`uvm_component_utils(APB_driver)

	virtual APB_interface.DRV_MP vif;			// create a handle for virtual interface here for APB_interface class
	
	APB_agent_config apb_cfg;			// Declaring handle for agent configuration
	
	
	extern function new(string name = "APB_driver", uvm_component parent);

	extern function void build_phase(uvm_phase phase);

	extern function void connect_phase(uvm_phase phase);

	extern task run_phase(uvm_phase phase);

	extern task send_to_dut(APB_txn txn);	

endclass



	function APB_driver :: new (string name = "APB_driver", uvm_component parent);

		super.new(name,parent);

	endfunction 



	
	function void APB_driver :: build_phase (uvm_phase phase);

		super.build_phase(phase);

		`uvm_info(get_type_name(), "APB_DRIVER BUILT",UVM_MEDIUM)

		if(!uvm_config_db #(APB_agent_config):: get (this,"","APB_agent_config",apb_cfg))	
		// write the proper agent configuration file get

			`uvm_fatal("APB_driver","Not able to get the agent configuration check if set or not")

	endfunction


	
	function void APB_driver :: connect_phase(uvm_phase phase); 

		super.connect_phase(phase); //actually there is no super.connect_phase necessary here

		vif = apb_cfg.vif ;	// give the name of the configuration file object here

	endfunction



	
	task APB_driver :: run_phase(uvm_phase phase);

		super.run_phase(phase);
		
		@ (vif.drv_cb);

		vif.drv_cb.PRESET_N <= 1'b0;

		@(vif.drv_cb);

		vif.drv_cb.PRESET_N <= 1'b1;
			
		forever

			begin

			`uvm_info(get_type_name(),$sformatf("Waiting for the transaction from sequencer"),UVM_LOW)

			seq_item_port.get_next_item(req);

			`uvm_info(get_type_name(),$sformatf("The transaction received from sequencer is %s",req.sprint()),UVM_LOW)

			send_to_dut(req);

			seq_item_port.item_done();

			end
		
	endtask

	task APB_driver :: send_to_dut (APB_txn txn);

	`uvm_info("APB_DRIVER","This is IDLE_STATE",UVM_LOW)
	
		@(vif.drv_cb);

		`uvm_info("APB_DRIVER","This is SETUP_STATE",UVM_LOW)

		vif.drv_cb.PRESET_N <= txn.PRESET_N;
		
		vif.drv_cb.PSEL_I <= 1'b1;
		
		vif.drv_cb.PENABLE_I <= 1'b0;
		
		vif.drv_cb.PADDR_I <= txn.PADDR_I;
		
		vif.drv_cb.PWRITE_I <= txn.PWRITE_I;
		
		if(txn.PWRITE_I==1)

			begin
		
				vif.drv_cb.PWDATA_I <= txn.PWDATA_I;

			end

		/*`uvm_info(get_full_name(),$sformatf("The transaction is sent to DUT in setup phase *****\n
											 PRESET_N = %s \n PSEL_I = %s \n PENABLE_I = %s
											 \n PADDR_I = %s \n PWRITE_I = %s \n PWDATA_I = %s",vif.drv_cb.sprint()),UVM_LOW)*/
	/*	`uvm_info("DRV", $sformatf(" The Driver is in setup phase and the values are\n%s\n%-10s : %0d'b%0b\n%-10s : %0d'h%0h\n%-10s : %0d'b%0b\n%-10s : 
		%0d'b%0b\n%-10s : %0d'b%0b\n%-10s : %0d'h%0h\n%-10s : %0d'h%0h\n%-10s : %0d'b%0b\n%s",
          "--------------------------------",
          "PRESET_N",  1, vif.drv_cb.PRESET_N,
          "PADDR_I",   3, vif.drv_cb.PADDR_I,
          "PSEL_I",    1, vif.drv_cb.PSEL_I,
          "PENABLE_I", 1, vif.drv_cb.PENABLE_I,
          "PWRITE_I",  1, vif.drv_cb.PWRITE_I,
          "PWDATA_I",  8, vif.drv_cb.PWDATA_I,
          "PRDATA_O",  8, vif.drv_cb.PRDATA_O,
          "PREADY_O",  1, vif.drv_cb.PREADY_O,
          "--------------------------------"), UVM_LOW)		*/						
		
		@(vif.drv_cb);

		`uvm_info("APB_DRIVER","This is ENABLE_STATE",UVM_LOW)
		
		vif.drv_cb.PENABLE_I <= 1'b1;

//		`uvm_info(get_full_name(),$sformatf("The FSM is in enable phase %s",txn.sprint()),UVM_LOW)
	/*		`uvm_info("DRV", $sformatf(" The Driver is in enable phase and the values are\n%s\n%-10s : %0d'b%0b\n%-10s : %0d'h%0h\n%-10s : %0d'b%0b\n%-10s : %0d'b%0b\n%-10s : %0d'b%0b\n%-10s : %0d'h%0h\n%-10s : %0d'h%0h\n%-10s : %0d'b%0b\n%s",
          "--------------------------------",
          "PRESET_N",  1, vif.drv_cb.PRESET_N,
          "PADDR_I",   3, vif.drv_cb.PADDR_I,
          "PSEL_I",    1, vif.drv_cb.PSEL_I,
          "PENABLE_I", 1, vif.drv_cb.PENABLE_I,
          "PWRITE_I",  1, vif.drv_cb.PWRITE_I,
          "PWDATA_I",  8, vif.drv_cb.PWDATA_I,
          "PRDATA_O",  8, vif.drv_cb.PRDATA_O,
          "PREADY_O",  1, vif.drv_cb.PREADY_O,
          "--------------------------------"), UVM_LOW)*/
		wait(vif.drv_cb.PREADY_O)
		
		if(txn.PWRITE_I == 0)

		begin
			txn.PRDATA_O = vif.drv_cb.PRDATA_O;

			`uvm_info(get_full_name(),$sformatf("The data read from the PRDATA is %b",txn.PRDATA_O),UVM_LOW)
		end


		
		`uvm_info(get_full_name(),$sformatf("The transaction sent to the DUT is %s",txn.sprint()),UVM_LOW)
		
		@(vif.drv_cb); //Getting back to idle phase of the FSM

		vif.drv_cb.PSEL_I <= 1'b0;

		vif.drv_cb.PENABLE_I <= 1'b0;
		
		
	endtask
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
						
	
