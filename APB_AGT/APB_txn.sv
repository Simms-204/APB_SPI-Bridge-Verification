/************************************************************************************************************************************************************************
File name = APB_txn.sv


Author name = Simhadri M H


version = 7

************************************************************************************************************************************************************************/


class APB_txn extends uvm_sequence_item;

	//`uvm_object_utils(APB_txn)
	
	//bit PCLK;

	rand bit PRESET_N;	// randomizing reset

	rand bit [2:0] PADDR_I;	// randomizing P address

	bit  PSEL_I;

	bit PENABLE_I;

	rand bit PWRITE_I;	// randomizing P write signal

	rand bit [7:0]PWDATA_I; // randomizing Pwdata signal

	bit [7:0] PRDATA_O;

	bit PREADY_O;

	bit PSLVERR_O;


	constraint valid_addr {

		if(!PWRITE_I)

			PADDR_I inside {[0:3],5};

		else

			PADDR_I inside {[0:2],5};
	}

	constraint valid_reset{

		PRESET_N dist { 0 := 1 , 1 := 99};

	}
	


	`uvm_object_utils_begin(APB_txn)

		//`uvm_field_int(PCLK,UVM_ALL_ON)  // PCLK not a txn field (bit PCLK is commented out)

		`uvm_field_int(PRESET_N,UVM_ALL_ON)

		`uvm_field_int(PADDR_I,UVM_ALL_ON)

		`uvm_field_int(PSEL_I,UVM_ALL_ON)

		`uvm_field_int(PENABLE_I,UVM_ALL_ON)

		`uvm_field_int(PWRITE_I,UVM_ALL_ON)

		`uvm_field_int(PWDATA_I,UVM_ALL_ON)

		`uvm_field_int(PRDATA_O,UVM_ALL_ON)

		`uvm_field_int(PREADY_O,UVM_ALL_ON)

		`uvm_field_int(PSLVERR_O,UVM_ALL_ON)

	`uvm_object_utils_end
	
	
	extern function new (string name = "APB_txn");

	extern function void post_randomize();

endclass

	function APB_txn :: new (string name = "APB_txn");

		super.new(name);

	endfunction	




	function void APB_txn :: post_randomize();

		bit [7:0] ctrl_reg_1_mask = 8'b1111_1111;

		bit [7:0] ctrl_reg_2_mask = 8'b0001_1011;

		bit [7:0] baud_rate_reg_mask = 8'b0111_0111;

		bit [7:0] status_reg_mask = 8'b0000_0000;

		bit [7:0] data_reg_mask = 8'b1111_1111;

	
	if(PWRITE_I)

			begin

					case (PADDR_I)
					
						3'b000 : PWDATA_I = PWDATA_I & ctrl_reg_1_mask;

						3'b001 : PWDATA_I = PWDATA_I & ctrl_reg_2_mask;

						3'b010 : PWDATA_I = PWDATA_I & baud_rate_reg_mask;

						3'b011 : PWDATA_I = PWDATA_I & status_reg_mask;

						3'b101 : PWDATA_I = PWDATA_I & data_reg_mask;

					endcase

			end

	endfunction

