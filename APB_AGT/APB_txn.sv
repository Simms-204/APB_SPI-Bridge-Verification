/************************************************************************************************************************************************************************
File name = APB_txn.sv


Author name = Simhadri M H


version = 7

************************************************************************************************************************************************************************/


class APB_txn extends uvm_sequence_item;

	//`uvm_object_utils(APB_txn)
	
	bit PCLK;
	rand bit PRESET_N;	// randomizing reset
	rand bit [2:0] PADDR_I;	// randomizing P address
	bit  PSEL_I;
	bit PENABLE_I;
	rand bit PWRITE_I;	// randomizing P write signal
	rand bit [7:0]PWDATA_I; // randomizing Pwdata signal
	bit [7:0] PRDATA_O;
	bit PREADY_O;
	bit PSLVERR_O;
	
	`uvm_object_utils_begin(APB_txn)
		`uvm_field_int(PCLK,UVM_ALL_ON)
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
endclass

	function APB_txn :: new (string name = "APB_txn");
		super.new(name);
	endfunction	
