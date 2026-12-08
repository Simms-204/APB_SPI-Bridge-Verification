/************************************************************************************************************************************************************************
File name = APB_SPI_scoreboard.sv


Author name = Simhadri M H


version = 

************************************************************************************************************************************************************************/

class APB_SPI_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(APB_SPI_scoreboard)

    uvm_tlm_analysis_fifo #(APB_txn) APB_fifo;	// FIFO for APB transaction class

    uvm_tlm_analysis_fifo #(SPI_txn) SPI_fifo;	// FIFO for SPI transaction class

    APB_SPI_ENV_config env_cfg;	// Handle for the environment configuration class

     APB_txn APB_txn_h;	// Handle for APB transaction class

     SPI_txn SPI_txn_h;	// Handle for SPI transaction class

     APB_txn APB_cov_h;	// Handle for APB coverage class

     SPI_txn SPI_cov_h;	// Handle for SPI coverage class

    bit reset_case;

    bit low_pwr_case;

    bit [7:0] ctrl_reg_1;

    bit [7:0] ctrl_reg_2;

    bit [7:0] status_reg;

    bit [7:0] baud_rate_reg;

    bit [7:0] data_reg;

    int success_count_miso;

    int success_count_mosi;

    extern function new (string name = "APB_SPI_scoreboard", uvm_component parent = null);

    extern function void build_phase (uvm_phase phase);

    extern function void connect_phase (uvm_phase phase);

    extern task run_phase (uvm_phase phase);

    extern task compare_data ();

    extern task compare_data_1();


    covergroup write_cov;
        	        
	       	option.per_instance = 1;
	       	
		     RESET:coverpoint APB_cov_h.PRESET_N{bins rst={0,1};}
		 
       		 ADDR:coverpoint APB_cov_h.PADDR_I{bins addr[]={0,1,2,3,5};}
       		 
             SELX:coverpoint APB_cov_h.PSEL_I{bins sel={0,1};}
                 
        	 ENABLE:coverpoint APB_cov_h.PENABLE_I{bins enb={0,1};}
        	 
       		 WRITE:coverpoint APB_cov_h.PWRITE_I{bins write ={0,1};}
       		 
       		 READY:coverpoint APB_cov_h.PREADY_O{bins ready={0,1};}
       		 
        	 ERROR:coverpoint APB_cov_h.PSLVERR_O{bins err={0,1};}
        	 
        	 WDATA:coverpoint APB_cov_h.PWDATA_I{bins low={[8'h00:8'hff]};}
        	 
        	 RDATA:coverpoint APB_cov_h.PRDATA_O{bins low={[8'h00:8'hff]};}
         
       		 selx_enable:cross SELX,ENABLE;
       		 
       		 sel_enable_read:cross SELX,ENABLE,READY;

    endgroup

    covergroup read_cov;


                option.per_instance = 1;
                
                SLAVE_SELECT:coverpoint SPI_cov_h.ss_i{ bins ss1={0,1}; }
                
                MISO_DATA   :coverpoint SPI_cov_h.miso_o{ bins low = { [ 8'h00 : 8'hff ] }; }
                
                MOSI_DATA   :coverpoint SPI_cov_h.mosi_i{ bins low = { [ 8'h00 : 8'hff ] }; }
                
                SPI_INTER_REQ:coverpoint SPI_cov_h.spi_intr_rqst_i{bins inpt ={0,1};}
    
    endgroup



endclass  

function APB_SPI_scoreboard :: new (string name = "APB_SPI_scoreboard", uvm_component parent = null);

    super.new(name, parent);

    APB_fifo = new("APB_fifo", this);

    SPI_fifo = new("SPI_fifo", this);

    APB_cov_h = new("APB_cov_h");

    SPI_cov_h = new("SPI_cov_h");

    write_cov = new();

    read_cov  = new();

endfunction


function void APB_SPI_scoreboard :: build_phase (uvm_phase phase);

    super.build_phase(phase);

    if(!uvm_config_db #(APB_SPI_ENV_config)::get(this,"","APB_SPI_ENV_config",env_cfg))

        `uvm_fatal("APB_SPI_SCOREBOARD", "No env_cfg found")

    if(!uvm_config_db #(bit)::get(this,"","reset_case",reset_case))

        `uvm_info("APB_SPI_SCOREBOARD", "No reset_case found", UVM_LOW)
    
    else

        `uvm_info("APB_SPI_SCOREBOARD", " reset_case found", UVM_LOW)

    if(!uvm_config_db #(bit)::get(this,"","low_pwr_case",low_pwr_case))

        `uvm_info("APB_SPI_SCOREBOARD", "No low_pwr_case found",UVM_LOW)

    else
    
        `uvm_info("APB_SPI_SCOREBOARD", " low_pwr_case found", UVM_LOW)

endfunction

function void APB_SPI_scoreboard :: connect_phase (uvm_phase phase);

    super.connect_phase(phase);

endfunction

task APB_SPI_scoreboard :: run_phase (uvm_phase phase);

    super.run_phase(phase);

    fork
            forever begin

                APB_fifo.get(APB_txn_h);

                `uvm_info( get_type_name(),$sformatf( "the APB transaction from scoreboard is \n %s", APB_txn_h.sprint() ), UVM_LOW )

                APB_cov_h = APB_txn_h;

                write_cov.sample();

                compare_data_1 ();

            end


            forever begin

                SPI_fifo.get(SPI_txn_h);

                `uvm_info( get_type_name(),$sformatf( "the SPI transaction from scoreboard is \n %s", SPI_txn_h.sprint() ), UVM_LOW )

                SPI_cov_h = SPI_txn_h;

                read_cov.sample();

                compare_data();
                
            end
    join

endtask


task APB_SPI_scoreboard :: compare_data();

        wait(APB_txn_h != null);

        wait(SPI_txn_h != null);

        $display("the transactions got from APB and SPI are \n APB_txn \n %s \n\n SPI_txn \n %s",APB_txn_h.sprint(),SPI_txn_h.sprint());

        if( APB_txn_h.PWRITE_I && APB_txn_h.PADDR_I == 3'b101 ) 
	        
            begin
		
        if( APB_txn_h.PWDATA_I == SPI_txn_h.mosi_i ) 
		
            begin
                
                success_count_mosi ++;
                
                `uvm_info( get_type_name(),$sformatf( "write operation success\n success_count_mosi is %d ",success_count_mosi), UVM_LOW )
		
            end
		
		else

		    begin
			    `uvm_info( get_type_name(), "write operation error", UVM_LOW )
		    end	
	end
	
endtask : compare_data




task APB_SPI_scoreboard :: compare_data_1();

    if(reset_case)
        begin

        if(!APB_txn_h.PWRITE_I && APB_txn_h.PADDR_I == 3'b000)

            ctrl_reg_1 = APB_txn_h.PRDATA_O;

        if(!APB_txn_h.PWRITE_I && APB_txn_h.PADDR_I == 3'b001)

            ctrl_reg_2 = APB_txn_h.PRDATA_O;

        if(!APB_txn_h.PWRITE_I && APB_txn_h.PADDR_I == 3'b010)

            status_reg = APB_txn_h.PRDATA_O;

        if(!APB_txn_h.PWRITE_I && APB_txn_h.PADDR_I == 3'b011)

            baud_rate_reg = APB_txn_h.PRDATA_O;
        
        if(!APB_txn_h.PWRITE_I && APB_txn_h.PADDR_I == 3'b101)

            data_reg = APB_txn_h.PRDATA_O;




    		if( ( ctrl_reg_1 == 8'b0000_0100 ) && 
		        ( ctrl_reg_2 == 8'b0000_0000 ) && 
		        ( baud_rate_reg == 8'b0000_0000 ) && 
		        ( status_reg == 8'h20 ) && 
		        ( data_reg == 8'h00 ) ) 

		        begin

			        `uvm_info( get_type_name(), "reset test case is success", UVM_LOW )

		        end
		
		    else

		        begin
			        
                    `uvm_error( get_type_name(), "error at reset test case" )
		        end
			
	end


    else if (low_pwr_case)
        begin
        
        if(!APB_txn_h.PWRITE_I && APB_txn_h.PADDR_I == 3'b101)

            data_reg = APB_txn_h.PRDATA_O;

        if(data_reg == APB_txn_h.PRDATA_O)

            begin

                
                `uvm_info( get_type_name(), "low power mode test case is success", UVM_LOW )

                

            end

        else

            begin

                `uvm_error( get_type_name(), "error at low power mode test case" )

            end
        end


        else
            begin

                if(!APB_txn_h.PWRITE_I && APB_txn_h.PADDR_I == 3'b101) 
                
                    begin

                        wait (SPI_txn_h != null);

                        if( APB_txn_h.PRDATA_O == SPI_txn_h.miso_o ) 
                        
                            begin
                            
                                success_count_miso ++;


                                `uvm_info( get_type_name(),$sformatf( "read operation success , \nsuccess_count_miso is %d",success_count_miso), UVM_LOW )
                            
                            end
                        
                        else

                            begin
                                `uvm_error( get_type_name(), "read operation error" )
                                 `uvm_info( get_type_name(),$sformatf( "the APB and SPI transaction which are not equal are   \n %s \n %s", SPI_txn_h.sprint(), APB_txn_h.sprint() ), UVM_LOW )
                            end	
                    end
             
            end
endtask
