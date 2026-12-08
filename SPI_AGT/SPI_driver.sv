/************************************************************************************************************************************************************************
File name = SPI_driver.sv


Author name = Simhadri M H


version = 8

************************************************************************************************************************************************************************/

class SPI_driver extends uvm_driver#(SPI_txn);
	
	`uvm_component_utils(SPI_driver)

	virtual SPI_interface.DRV_MP vif;			// create a handle for virtual interface here for SPI_interface class
	
	SPI_agent_config spi_cfg;			// Declaring handle for agent configuration
	
	bit [7:0] ctrl;					// This is for getting the cpol_cphase bits
	
	bit lsbfe;

	bit cpol;
	
	bit cpha;

	extern function new(string name = "SPI_driver", uvm_component parent);

	extern function void build_phase(uvm_phase phase);

	extern function void connect_phase(uvm_phase phase);

	extern task run_phase(uvm_phase phase);

	extern task send_data_dut(SPI_txn txn);	

endclass

	function SPI_driver :: new (string name = "SPI_driver", uvm_component parent);

		super.new(name,parent);

	endfunction 
	
	function void SPI_driver :: build_phase (uvm_phase phase);

		super.build_phase(phase);

		`uvm_info(get_type_name(), "SPI_DRIVER BUILT",UVM_MEDIUM)

		if(!uvm_config_db #(SPI_agent_config):: get (this,"","SPI_agent_config",spi_cfg))	// write the proper agent configuration file get

			`uvm_fatal("SPI_driver","Not able to get the agent configuration check if set or not")

		if(!uvm_config_db #(bit [7:0]) :: get (this, "", "bit[7:0]",ctrl))

			`uvm_fatal ("SPI_driver", "Not able to get the ctrl  register 1 bits from test")


	endfunction
	
	function void SPI_driver :: connect_phase(uvm_phase phase); 

		super.connect_phase(phase); //actually there is no super.connect_phase necessary here

		vif = spi_cfg.vif ;	// give the name of the configuration file object here

		lsbfe = ctrl[0];

        cpol = ctrl[3];

        cpha = ctrl[2];

	endfunction
	
	task SPI_driver :: run_phase(uvm_phase phase);

		forever 

			begin
		
			seq_item_port.get_next_item(req);
						
			send_data_dut(req);

			seq_item_port.item_done();

			end

	endtask

	task SPI_driver :: send_data_dut(SPI_txn txn);

		`uvm_info(get_type_name(), " IN SPI_DRIVER",UVM_MEDIUM)
		
		wait(vif.drv_cb.ss_i == 0); // waits for the slave select to go low
		
			`uvm_info("IN SPI_DRIVER","Slave select signal is low",UVM_MEDIUM)

		if(!cpha)
			
			begin
				
				vif.drv_cb.miso_o <= txn.miso_o[(lsbfe)? 0:7];
			
			end

		for(int i = (cpha) ? 0 : 1 ; i < 8 ; i++)

			begin
				if( cpol ^ cpha )
					begin
						@(posedge vif.drv_cb.sclk);
					end
				else
					begin
						@(negedge vif.drv_cb.sclk);
					end


				vif.drv_cb.miso_o <= txn.miso_o[(lsbfe) ? i : 7 - i];

				`uvm_info("SPI_DRIVER",$sformatf("data passed from driver to DUT is %s",txn.sprint()),UVM_LOW)
			
			end
		
	endtask
