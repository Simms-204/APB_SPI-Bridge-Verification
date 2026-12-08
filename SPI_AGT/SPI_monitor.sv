/************************************************************************************************************************************************************************
File name = SPI_monitor.sv


Author name = Simhadri M H


version = 9

************************************************************************************************************************************************************************/
class SPI_monitor extends uvm_monitor;

	`uvm_component_utils(SPI_monitor)

	virtual SPI_interface.MON_MP vif;	// create a handle for virtual interface here for SPI_interface class
	
	SPI_agent_config spi_cfg;

	SPI_txn txn;

	bit [7:0] ctrl ;

	bit cpol;
	
	bit cpha;

	bit lsbfe;
	
	uvm_analysis_port #(SPI_txn) monitor_port;

	extern function new(string name = "SPI_monitor", uvm_component parent);
	
	extern function void build_phase(uvm_phase phase);
	
	extern function void connect_phase(uvm_phase phase);
	
	extern task run_phase(uvm_phase phase);
	
	extern task collect_data();
	
endclass

	function SPI_monitor :: new (string name = "SPI_monitor", uvm_component parent);

		super.new(name,parent);

		monitor_port = new("monitor_port",this);

	endfunction 
	
	
	
	function void SPI_monitor :: build_phase (uvm_phase phase);

		super.build_phase(phase);
		
		`uvm_info(get_type_name(), "SPI_MONITOR BUILT",UVM_MEDIUM)
		
		if(!uvm_config_db #(SPI_agent_config):: get (this, "", "SPI_agent_config", spi_cfg))	// write the proper agent configuration file get

			`uvm_fatal("SPI_driver","Not able to get the agent configuration check if set or not")

		if(!uvm_config_db #(bit [7:0]) :: get (this, "", "bit[7:0]",ctrl))

            `uvm_fatal ("SPI_driver", "Not able to get the ctrl  register 1 bits from test")

					
	endfunction
	
	
	
	
	function void SPI_monitor :: connect_phase(uvm_phase phase); 
	
		super.connect_phase(phase);		//actually there is no super.connect_phase necessary here
		
		vif = spi_cfg.vif; 	// give the name of the configuration file object here
		
		lsbfe = ctrl[0];

        cpol = ctrl[3];

        cpha = ctrl[2];

	endfunction
	
	
	
	task SPI_monitor :: run_phase (uvm_phase phase);
	
		forever

			begin
			
			collect_data();
			
			end
			
	endtask
	
	
	
	task SPI_monitor :: collect_data ();
	
		txn = SPI_txn :: type_id :: create ("txn");
		
		
			
				//wait(!vif.mon_cb.ss_i);
				
				wait(vif.mon_cb.ss_i == 1);   // first: make sure we're BETWEEN frames (SS high)
				wait(vif.mon_cb.ss_i == 0);   // then: SS goes low = a NEW frame starts
				
					`uvm_info("IN SPI_MONITOR","Slave select signal is low",UVM_MEDIUM)					
					for(int i = 0 ; i < 8 ; i++)

						begin
						
						int idx = (lsbfe) ? i : 7 - i; 
						
						if(cpol ^ cpha)
							begin
								@(negedge vif.mon_cb.sclk);
							end
						else
							begin
								@(posedge vif.mon_cb.sclk);
							end
							
						txn.mosi_i[idx] = vif.mon_cb.mosi_i;
						
						txn.miso_o[idx] = vif.mon_cb.miso_o;
					
						txn.spi_intr_rqst_i = vif.mon_cb.spi_intr_rqst_i;

						`uvm_info("SPI_MONITOR", $sformatf("The monitored data from SPI_MONITOR IS %s",txn.sprint()),UVM_LOW)

						end
	
						monitor_port.write(txn);		
	endtask
		
