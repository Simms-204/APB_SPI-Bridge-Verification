/************************************************************************************************************************************************************************
File name = APB_SPI_test.sv


Author name = Simhadri M H


version = 16

************************************************************************************************************************************************************************/

class APB_SPI_test extends uvm_test;

	`uvm_component_utils(APB_SPI_test)
	
	APB_SPI_ENV envh;	//Declared handle of environment class
	
	APB_SPI_ENV_config apb_spi_env_config; 	// Declared the APB_SPI_ENV_config class handle
	
	APB_agent_config apb_cfg; 		//Declared the apb configuration class handle
	
	SPI_agent_config spi_cfg;		//Declared the spi configuration class handle
	
	bit has_apbagent = 1;		// has_apbagent
	
	bit has_spiagent = 1;			// has_spiagent
	
	bit has_virtualsequencer = 1;

	bit has_scoreboard = 1;

	bit [7:0] ctrl;

	bit reset_case;

	bit low_pwr_case;

	extern function new (string name = "APB_SPI_test", uvm_component parent);
	
	extern function void build_phase (uvm_phase phase);
	
	extern function config_protocol();
	
	extern virtual function void end_of_elaboration_phase(uvm_phase phase);
	
endclass

function APB_SPI_test :: new (string name = "APB_SPI_test",uvm_component parent);
	
		super.new(name,parent);
	
endfunction


function void APB_SPI_test :: build_phase (uvm_phase phase);
	super.build_phase(phase);
	
	
	apb_spi_env_config = APB_SPI_ENV_config :: type_id :: create ("apb_spi_env_config");
	
	spi_cfg = SPI_agent_config :: type_id :: create ("spi_cfg");
	
	apb_cfg = APB_agent_config :: type_id :: create ("apb_cfg");
	
	config_protocol();
	
	
	
	envh = APB_SPI_ENV :: type_id :: create ("envh",this);
	
endfunction


function APB_SPI_test :: config_protocol();
	if(has_apbagent)
		begin
		apb_cfg.is_active = UVM_ACTIVE;
		
		if(!uvm_config_db #(virtual APB_interface):: get (this,"","APB_interface",apb_cfg.vif))
			`uvm_fatal("APB_SPI_test's apb_cfg","couldn't get the virtual interface to apb_cfg's interface")
			
		apb_spi_env_config.apb_cfg = apb_cfg;
		
		end
		
	if(has_spiagent)
		
		begin
		
		spi_cfg.is_active = UVM_ACTIVE;
		
		if(!uvm_config_db #(virtual SPI_interface):: get (this,"","SPI_interface",spi_cfg.vif))
			`uvm_fatal("APB_SPI_test's spi_cfg","couldn't get the virtual interface to spi_cfg's interface")
			
		apb_spi_env_config.spi_cfg = spi_cfg;
		
		end
		
		apb_spi_env_config.has_apbagent = has_apbagent;
  		apb_spi_env_config.has_spiagent = has_spiagent;
  		apb_spi_env_config.has_virtualsequencer = has_virtualsequencer;
		apb_spi_env_config.has_scoreboard = has_scoreboard;
		
		uvm_config_db #(APB_SPI_ENV_config) :: set (this,"*","APB_SPI_ENV_config",apb_spi_env_config);
endfunction

function void APB_SPI_test::end_of_elaboration_phase(uvm_phase phase);
  		super.end_of_elaboration_phase(phase);
 
 		 uvm_top.print_topology();
 		 
endfunction : end_of_elaboration_phase
		
	
	
class reset_test extends APB_SPI_test;

	`uvm_component_utils(reset_test)

	reset_vseq rst_vseq;

	extern function new (string name = "reset_test",uvm_component parent);

	extern function void build_phase (uvm_phase phase);

	extern task run_phase (uvm_phase phase);

endclass


	function reset_test :: new (string name = "reset_test",uvm_component parent);

		super.new (name,parent);

	endfunction

	function void reset_test :: build_phase (uvm_phase phase);

		super.build_phase(phase);

		ctrl = 8'b1111_1111;

		reset_case = 1'b1;

	uvm_config_db #(bit [7:0]):: set (this,"*","bit[7:0]",ctrl);

	uvm_config_db #(bit) :: set (this,"*","reset_case",reset_case);


	endfunction

	
	task reset_test :: run_phase (uvm_phase phase);

		super.run_phase (phase);

		phase.raise_objection(this);

		rst_vseq = reset_vseq :: type_id :: create ("rst_vseq");
	
		rst_vseq.start(envh.apb_spi_vir_seqrh);

		phase.drop_objection(this);		

	endtask

class cpol0cpha0lsb1_test extends APB_SPI_test;

	`uvm_component_utils(cpol0cpha0lsb1_test)

	cpol0cpha0lsb1_vseq c0c0l1seq;

	extern function new (string name = "cpol0cpha0lsb1_test",uvm_component parent);

	extern function void build_phase (uvm_phase phase);

	extern task run_phase (uvm_phase phase);

endclass


	function cpol0cpha0lsb1_test :: new (string name = "cpol0cpha0lsb1_test",uvm_component parent);

		super.new (name,parent);

	endfunction

	function void cpol0cpha0lsb1_test :: build_phase (uvm_phase phase);

		super.build_phase(phase);

		ctrl = 8'b1111_0011;

	uvm_config_db #(bit [7:0]):: set (this,"*","bit[7:0]",ctrl);



	endfunction

	
	task cpol0cpha0lsb1_test :: run_phase (uvm_phase phase);

		super.run_phase (phase);

		phase.raise_objection(this);

		c0c0l1seq = cpol0cpha0lsb1_vseq :: type_id :: create ("cpol0cpha0lsb1_vseq");
	
		c0c0l1seq.start(envh.apb_spi_vir_seqrh);

		phase.drop_objection(this);		

	endtask



class cpol0cpha0lsb0_test extends APB_SPI_test;

	`uvm_component_utils(cpol0cpha0lsb0_test)

	cpol0cpha0lsb0_vseq c0c0l0seq;

	extern function new (string name = "cpol0cpha0lsb0_test",uvm_component parent);

	extern function void build_phase (uvm_phase phase);

	extern task run_phase (uvm_phase phase);

endclass


	function cpol0cpha0lsb0_test :: new (string name = "cpol0cpha0lsb0_test",uvm_component parent);

		super.new (name,parent);

	endfunction

	function void cpol0cpha0lsb0_test :: build_phase (uvm_phase phase);

		super.build_phase(phase);

		ctrl = 8'b1111_0010;

	uvm_config_db #(bit [7:0]):: set (this,"*","bit[7:0]",ctrl);



	endfunction

	
	task cpol0cpha0lsb0_test :: run_phase (uvm_phase phase);

		super.run_phase(phase);
		
		phase.raise_objection(this);

		c0c0l0seq = cpol0cpha0lsb0_vseq :: type_id :: create ("cpol0cpha0lsb0_vseq");
	
		c0c0l0seq.start(envh.apb_spi_vir_seqrh);

		phase.drop_objection(this);		

	endtask





class cpol0cpha1lsb1_test extends APB_SPI_test;

	`uvm_component_utils(cpol0cpha1lsb1_test)

	cpol0cpha1lsb1_vseq c0c1l1seq;

	extern function new (string name = "cpol0cpha1lsb1_test",uvm_component parent);

	extern function void build_phase (uvm_phase phase);

	extern task run_phase (uvm_phase phase);

endclass


	function cpol0cpha1lsb1_test :: new (string name = "cpol0cpha1lsb1_test",uvm_component parent);

		super.new (name,parent);

	endfunction

	function void cpol0cpha1lsb1_test :: build_phase (uvm_phase phase);

		super.build_phase(phase);

		ctrl = 8'b1111_0111;

	uvm_config_db #(bit [7:0]):: set (this,"*","bit[7:0]",ctrl);



	endfunction

	
	task cpol0cpha1lsb1_test :: run_phase (uvm_phase phase);

		super.run_phase(phase);
		
		phase.raise_objection(this);

		c0c1l1seq = cpol0cpha1lsb1_vseq :: type_id :: create ("cpol0cpha1lsb1_vseq");
	
		c0c1l1seq.start(envh.apb_spi_vir_seqrh);

		phase.drop_objection(this);		

	endtask




class cpol0cpha1lsb0_test extends APB_SPI_test;

	`uvm_component_utils(cpol0cpha1lsb0_test)

	cpol0cpha1lsb0_vseq c0c1l0seq;

	extern function new (string name = "cpol0cpha1lsb0_test",uvm_component parent);

	extern function void build_phase (uvm_phase phase);

	extern task run_phase (uvm_phase phase);

endclass


	function cpol0cpha1lsb0_test :: new (string name = "cpol0cpha1lsb0_test",uvm_component parent);

		super.new (name,parent);

	endfunction

	function void cpol0cpha1lsb0_test :: build_phase (uvm_phase phase);

		super.build_phase(phase);

		ctrl = 8'b1111_0110;

	uvm_config_db #(bit [7:0]):: set (this,"*","bit[7:0]",ctrl);



	endfunction

	
	task cpol0cpha1lsb0_test :: run_phase (uvm_phase phase);

		super.run_phase(phase);
		
		phase.raise_objection(this);

		c0c1l0seq = cpol0cpha1lsb0_vseq :: type_id :: create ("cpol0cpha1lsb0_vseq");
	
		c0c1l0seq.start(envh.apb_spi_vir_seqrh);

		phase.drop_objection(this);		

	endtask

	
class cpol1cpha0lsb1_test extends APB_SPI_test;

	`uvm_component_utils(cpol1cpha0lsb1_test)

	cpol1cpha0lsb1_vseq c1c0l1seq;

	extern function new (string name = "cpol1cpha0lsb1_test",uvm_component parent);

	extern function void build_phase (uvm_phase phase);

	extern task run_phase (uvm_phase phase);

endclass


	function cpol1cpha0lsb1_test :: new (string name = "cpol1cpha0lsb1_test",uvm_component parent);

		super.new (name,parent);

	endfunction

	function void cpol1cpha0lsb1_test :: build_phase (uvm_phase phase);

		super.build_phase(phase);

		ctrl = 8'b1111_1011;

	uvm_config_db #(bit [7:0]):: set (this,"*","bit[7:0]",ctrl);



	endfunction

	
	task cpol1cpha0lsb1_test :: run_phase (uvm_phase phase);

		super.run_phase(phase);
		
		phase.raise_objection(this);

		c1c0l1seq = cpol1cpha0lsb1_vseq :: type_id :: create ("cpol1cpha0lsb1_vseq");
	
		c1c0l1seq.start(envh.apb_spi_vir_seqrh);

		phase.drop_objection(this);		

	endtask


class cpol1cpha0lsb0_test extends APB_SPI_test;

	`uvm_component_utils(cpol1cpha0lsb0_test)

	cpol1cpha0lsb0_vseq c1c0l0seq;

	extern function new (string name = "cpol1cpha0lsb0_test",uvm_component parent);

	extern function void build_phase (uvm_phase phase);

	extern task run_phase (uvm_phase phase);

endclass


	function cpol1cpha0lsb0_test :: new (string name = "cpol1cpha0lsb0_test",uvm_component parent);

		super.new (name,parent);

	endfunction

	function void cpol1cpha0lsb0_test :: build_phase (uvm_phase phase);

		super.build_phase(phase);

		ctrl = 8'b1111_1010;

	uvm_config_db #(bit [7:0]):: set (this,"*","bit[7:0]",ctrl);



	endfunction

	
	task cpol1cpha0lsb0_test :: run_phase (uvm_phase phase);

		super.run_phase(phase);
		
		phase.raise_objection(this);

		c1c0l0seq = cpol1cpha0lsb0_vseq :: type_id :: create ("cpol1cpha0lsb0_vseq");
	
		c1c0l0seq.start(envh.apb_spi_vir_seqrh);

		phase.drop_objection(this);		

	endtask




class cpol1cpha1lsb1_test extends APB_SPI_test;

	`uvm_component_utils(cpol1cpha1lsb1_test)

	cpol1cpha1lsb1_vseq c1c1l1seq;

	extern function new (string name = "cpol1cpha1lsb1_test",uvm_component parent);

	extern function void build_phase (uvm_phase phase);

	extern task run_phase (uvm_phase phase);

endclass


	function cpol1cpha1lsb1_test :: new (string name = "cpol1cpha1lsb1_test",uvm_component parent);

		super.new (name,parent);

	endfunction

	function void cpol1cpha1lsb1_test :: build_phase (uvm_phase phase);

		super.build_phase(phase);

		ctrl = 8'b1111_1111;

	uvm_config_db #(bit [7:0]):: set (this,"*","bit[7:0]",ctrl);



	endfunction

	
	task cpol1cpha1lsb1_test :: run_phase (uvm_phase phase);

		super.run_phase(phase);
		
		phase.raise_objection(this);

		c1c1l1seq = cpol1cpha1lsb1_vseq :: type_id :: create ("cpol1cpha1lsb1_vseq");
	
		c1c1l1seq.start(envh.apb_spi_vir_seqrh);

		phase.drop_objection(this);		

	endtask


class cpol1cpha1lsb0_test extends APB_SPI_test;

	`uvm_component_utils(cpol1cpha1lsb0_test)

	cpol1cpha1lsb0_vseq c1c1l0seq;

	extern function new (string name = "cpol1cpha1lsb0_test",uvm_component parent);

	extern function void build_phase (uvm_phase phase);

	extern task run_phase (uvm_phase phase);

endclass


	function cpol1cpha1lsb0_test :: new (string name = "cpol1cpha1lsb0_test",uvm_component parent);

		super.new (name,parent);

	endfunction

	function void cpol1cpha1lsb0_test :: build_phase (uvm_phase phase);

		super.build_phase(phase);

		ctrl = 8'b1111_1110;

	uvm_config_db #(bit [7:0]):: set (this,"*","bit[7:0]",ctrl);



	endfunction

	
	task cpol1cpha1lsb0_test :: run_phase (uvm_phase phase);

		super.run_phase(phase);
		
		phase.raise_objection(this);

		c1c1l0seq = cpol1cpha1lsb0_vseq :: type_id :: create ("cpol1cpha1lsb0_vseq");
	
		c1c1l0seq.start(envh.apb_spi_vir_seqrh);

		phase.drop_objection(this);		

	endtask


class low_power_mode_test extends APB_SPI_test;

	`uvm_component_utils(low_power_mode_test)

	low_power_mode_vseqs lp_mod_seq;

	extern function new (string name = "low_power_mode_test",uvm_component parent);

	extern function void build_phase (uvm_phase phase);

	extern task run_phase (uvm_phase phase);


endclass


	function low_power_mode_test :: new (string name = "low_power_mode_test",uvm_component parent);

		super.new (name,parent);

	endfunction

	function void low_power_mode_test :: build_phase (uvm_phase phase);

		super.build_phase(phase);

		ctrl = 8'b1011_0010;

		low_pwr_case = 1'b1;

	uvm_config_db #(bit [7:0]):: set (this,"*","bit[7:0]",ctrl);

	uvm_config_db #(bit) :: set (this,"*","low_pwr_case",low_pwr_case);

	endfunction

	task low_power_mode_test :: run_phase (uvm_phase phase);

		super.run_phase(phase);
		
		phase.raise_objection(this);

		lp_mod_seq = low_power_mode_vseqs :: type_id :: create ("lp_mod_seq");
	
		lp_mod_seq.start(envh.apb_spi_vir_seqrh);

		phase.drop_objection(this);

	endtask
	