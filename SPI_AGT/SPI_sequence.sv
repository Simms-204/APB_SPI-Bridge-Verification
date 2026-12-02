


/************************************************************************************************************************************************************************
File name = SPI_sequencer.sv


Author name = Simhadri M H


version = 10

************************************************************************************************************************************************************************/


class SPI_sequence extends uvm_sequence #(SPI_txn);


	`uvm_object_utils(SPI_sequence)

	APB_SPI_ENV_config APB_SPI_cfg;

	extern function new (string name = "SPI_sequence");

	extern task body();

endclass

	function SPI_sequence :: new (string name = "SPI_sequence");

		super.new(name);

	endfunction


	task SPI_sequence :: body();

		if(!uvm_config_db #(APB_SPI_ENV_config)::get(null,get_full_name() , "APB_SPI_ENV_config",APB_SPI_cfg))

			`uvm_fatal("SPI_sequence","Not able to get the APB_SPI_ENV_configuration")

			

	endtask




class SPI_sequence1 extends SPI_sequence;

	`uvm_object_utils(SPI_sequence1)

	extern function new (string name = "SPI_sequence1");

        extern task body();
endclass


       function SPI_sequence1 :: new (string name = "SPI_sequence1");

                super.new(name);

        endfunction


        task SPI_sequence1 :: body();

		repeat(1)

		req = SPI_txn :: type_id :: create ("req");


		begin		

		start_item(req);

		assert(req.randomize());

		`uvm_info(get_type_name(),$sformatf("The SPI sequence is %s",req.sprint()),UVM_LOW)	

		finish_item(req);
	
		end

        endtask





