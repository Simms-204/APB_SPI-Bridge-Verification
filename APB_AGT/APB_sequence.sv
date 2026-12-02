/****************************************************************************************************************************
File name = APB_sequence.sv




Author = Simhadri M H




Version = 1
****************************************************************************************************************************/

class APB_sequence extends uvm_sequence #(APB_txn);

	`uvm_object_utils(APB_sequence)

	//bit [7:0]ctrl;

	APB_SPI_ENV_config env_cfg;	

	extern function new (string name = "APB_sequence");

	extern task body();

endclass:APB_sequence

	function APB_sequence :: new (string name = "APB_sequence");

		super.new (name);

	endfunction

	task APB_sequence :: body ();

		if(!uvm_config_db #(APB_SPI_ENV_config)::get(null,get_full_name(),"APB_SPI_ENV_config",env_cfg))

			begin

				`uvm_fatal("APB_sequence","Not getting the APB_SPI_ENV_config in the sequence")

			end

	
	endtask



class reset_sequence extends APB_sequence;

	`uvm_object_utils(reset_sequence)

	extern function new (string name =  "reset_sequence");

	extern task body();

endclass:reset_sequence
	

	function reset_sequence :: new (string name = "reset_sequence");
	
		super.new(name);

	endfunction



	task reset_sequence :: body ();

		super.body();

		req = APB_txn :: type_id :: create ("req");

		start_item(req);
		
		assert(!req.randomize() with {PRESET_N == 0; PWRITE_I == 1;PADDR_I ==  3'b000;} )
			`uvm_fatal("reset_sequence","randomization fails")
		`uvm_info(get_type_name(),$sformatf("Reset sequence on address 000 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);	

	
	
	
		start_item(req);

        assert(req.randomize() with {PRESET_N == 0; PWRITE_I == 1;PADDR_I ==  3'b001;} )
        
		`uvm_info(get_type_name(),$sformatf("Reset sequence on address 001 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);
       
	
		
		
		start_item(req);

        assert(req.randomize() with {PRESET_N == 0; PWRITE_I == 1;PADDR_I ==  3'b010;} )
        
		`uvm_info(get_type_name(),$sformatf("Reset sequence on address 010 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);
 
	
		
		
		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 0; PWRITE_I == 1;PADDR_I ==  3'b011;} )
        
		`uvm_info(get_type_name(),$sformatf("Reset sequence on address 011 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);



		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 0; PWRITE_I == 1;PADDR_I ==  3'b101;} )
        
		`uvm_info(get_type_name(),$sformatf("Reset sequence on address 101 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);

endtask



class cpol0cpha0lsb1 extends APB_sequence;

	`uvm_object_utils(cpol0cpha0lsb1)


	bit [7:0]ctrl;

	bit [7:0]data1;

	bit [7:0]data2;

	bit [7:0]data3;


	extern function new (string name = "cpol0cpha0lsb1");

	extern task body();

endclass


	function cpol0cpha0lsb1 :: new (string name = "cpol0cpha0lsb1");

		super.new (name);

	endfunction


	task cpol0cpha0lsb1 :: body ();

		super.body();

		if(!uvm_config_db #(bit [7:0]):: get (null,get_full_name(),"bit[7:0]",ctrl))

			begin

				`uvm_fatal("cpol0cpha0lsb1","Cannot able to get ctrl variable")

			end

		repeat(1)

		begin

		data1 = ctrl;
		data2 = 8'b00011000;
		data3 = 8'b00010001;
	
		req = APB_txn :: type_id :: create ("APB_txn");
		
		start_item(req);

		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b000; PWDATA_I  == data1 ;});

		`uvm_info(get_type_name(),$sformatf("The cpol0cpha0lsb1 sequence for address 000 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);



		start_item(req);

        assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b001; PWDATA_I  == data2 ;});

		`uvm_info(get_type_name(),$sformatf("The cpol0cpha0lsb1 sequence for address 001 %s",req.sprint()),UVM_LOW)

        finish_item(req);


		
		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I== 1;PADDR_I == 3'b010; PWDATA_I  == data3 ;});
               
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha0lsb1 sequence for address 010 %s",req.sprint()),UVM_LOW)
                
		finish_item(req);	




		start_item(req);

		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b101; PWDATA_I  == 8'hAB ;});
        
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha0lsb1 sequence for address 101 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);

		end
		
	endtask	
	
	
	
	
class cpol0cpha1lsb1 extends APB_sequence;

	`uvm_object_utils(cpol0cpha1lsb1)	
	
	
	bit [7:0]ctrl;

	bit [7:0]data1;

	bit [7:0]data2;

	bit [7:0]data3;


	extern function new (string name = "cpol0cpha1lsb1");

	extern task body();

endclass


	function cpol0cpha1lsb1 :: new (string name = "cpol0cpha1lsb1");

		super.new (name);

	endfunction


	task cpol0cpha1lsb1 :: body ();

		super.body();

		if(!uvm_config_db #(bit [7:0]):: get (null,get_full_name(),"bit[7:0]",ctrl))

			`uvm_fatal("cpol0cpha1lsb1","Cannot able to get ctrl variable")

		repeat(1)

		begin
		
		data1 = ctrl;
		data2 = 8'b00011000;
		data3 = 8'b00010001;
	
		req = APB_txn :: type_id :: create ("APB_txn");

		start_item(req);

		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b000; PWDATA_I  == data1 ;});

		`uvm_info(get_type_name(),$sformatf("The cpol0cpha1lsb1 sequence for address 000 %s",req.sprint()),UVM_LOW)

		finish_item(req);



		start_item(req);

        assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b001; PWDATA_I  == data2 ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha1lsb1 sequence for address 001 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);


		
		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I== 1;PADDR_I == 3'b010; PWDATA_I  == data3 ;});
                	
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha1lsb1 sequence for address 010 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);	



		start_item(req);

		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b101; PWDATA_I  == 8'hAB ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha1lsb1 sequence for address 101 %s",req.sprint()),UVM_LOW)
				
		finish_item(req);

		end
		
	endtask	
	

	
	
class cpol1cpha0lsb1 extends APB_sequence;

	`uvm_object_utils(cpol1cpha0lsb1)	
	
	
	bit [7:0]ctrl;

	bit [7:0]data1;

	bit [7:0]data2;

	bit [7:0]data3;


	extern function new (string name = "cpol1cpha0lsb1");

	extern task body();

endclass


	function cpol1cpha0lsb1 :: new (string name = "cpol1cpha0lsb1");

		super.new (name);

	endfunction


	task cpol1cpha0lsb1 :: body ();
		super.body();
		if(!uvm_config_db #(bit [7:0]):: get (null,get_full_name(),"bit[7:0]",ctrl))
			`uvm_fatal("cpol1cpha0lsb1","Cannot able to get ctrl variable")
		

		repeat(1)

		begin

		data1 = ctrl;
		data2 = 8'b00011000;
		data3 = 8'b00010001;
	
		req = APB_txn :: type_id :: create ("APB_txn");
		
		start_item(req);
		
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b000; PWDATA_I  == data1 ;});
		
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha0lsb0 sequence for address 000 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);



		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b001; PWDATA_I  == data2 ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha0lsb0 sequence for address 001 %s",req.sprint()),UVM_LOW)
                
		finish_item(req);
		


		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I== 1;PADDR_I == 3'b010; PWDATA_I  == data3 ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha0lsb0 sequence for address 010 %s",req.sprint()),UVM_LOW)
				
		finish_item(req);	



		start_item(req);
		
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b101; PWDATA_I  == 8'hAB ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha0lsb0 sequence for address 101 %s",req.sprint()),UVM_LOW)
                
		finish_item(req);

		end
		
	endtask	
	
	
class cpol1cpha1lsb1 extends APB_sequence;

	`uvm_object_utils(cpol1cpha1lsb1)	
	
	
	bit [7:0]ctrl;

	bit [7:0]data1;

	bit [7:0]data2;

	bit [7:0]data3;


	extern function new (string name = "cpol1cpha1lsb1");

	extern task body();

endclass


	function cpol1cpha1lsb1 :: new (string name = "cpol1cpha1lsb1");
		super.new (name);
	endfunction


	task cpol1cpha1lsb1 :: body ();
		super.body();
		if(!uvm_config_db #(bit [7:0]):: get (null,get_full_name(),"bit[7:0]",ctrl))
			`uvm_fatal("cpol1cpha1lsb1","Cannot able to get ctrl variable")
		
		repeat(1)

		begin
		
		data1 = ctrl;
		data2 = 8'b00011000;
		data3 = 8'b00010001;
	
		req = APB_txn :: type_id :: create ("APB_txn");
		
		start_item(req);
		
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b000; PWDATA_I  == data1 ;});
		
		`uvm_info(get_type_name(),$sformatf("The cpol1cpha1lsb1 sequence for address 000 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);



		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b001; PWDATA_I  == data2 ;});
               
		`uvm_info(get_type_name(),$sformatf("The cpol1cpha1lsb1 sequence for address 001 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);
		


		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I== 1;PADDR_I == 3'b010; PWDATA_I  == data3 ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol1cpha1lsb1 sequence for address 010 %s",req.sprint()),UVM_LOW)		
		
		finish_item(req);	

		
		
		start_item(req);
		
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b101; PWDATA_I  == 8'hAB ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol1cpha1lsb1 sequence for address 101 %s",req.sprint()),UVM_LOW)		
		
		finish_item(req);

		end
		
	endtask	
	
	

class cpol0cpha0lsb0 extends APB_sequence;

	`uvm_object_utils(cpol0cpha0lsb0)	
	
	
	bit [7:0]ctrl;

	bit [7:0]data1;

	bit [7:0]data2;

	bit [7:0]data3;


	extern function new (string name = "cpol0cpha0lsb0");

	extern task body();

endclass


	function cpol0cpha0lsb0 :: new (string name = "cpol0cpha0lsb0");
		super.new (name);
	endfunction


	task cpol0cpha0lsb0 :: body ();

		super.body();

		if(!uvm_config_db #(bit [7:0]):: get (null,get_full_name(),"bit[7:0]",ctrl))
			`uvm_fatal("cpol0cpha0lsb0","Cannot able to get ctrl variable")
		
		repeat(1)

		begin

		data1 = ctrl;
		data2 = 8'b00011000;
		data3 = 8'b00010001;
	
		req = APB_txn :: type_id :: create ("APB_txn");
		
		
		start_item(req);
		
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b000; PWDATA_I  == data1 ;});
		
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha0lsb0 sequence for address 000 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);



		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b001; PWDATA_I  == data2 ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha0lsb0 sequence for address 001 %s",req.sprint()),UVM_LOW)	
				
		finish_item(req);


		
		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I== 1;PADDR_I == 3'b010; PWDATA_I  == data3 ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha0lsb0 sequence for address 010 %s",req.sprint()),UVM_LOW)		
				
		finish_item(req);




		start_item(req);

		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b101; PWDATA_I  == 8'hAB ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha0lsb0 sequence for address 101 %s",req.sprint()),UVM_LOW)		
				
		finish_item(req);

		end
	endtask	
	
	

class cpol0cpha1lsb0 extends APB_sequence;

	`uvm_object_utils(cpol0cpha1lsb0)	
	
	
	bit [7:0]ctrl;

	bit [7:0]data1;

	bit [7:0]data2;

	bit [7:0]data3;


	extern function new (string name = "cpol0cpha1lsb0");

	extern task body();

endclass


	function cpol0cpha1lsb0 :: new (string name = "cpol0cpha1lsb0");
		super.new (name);
	endfunction


	task cpol0cpha1lsb0 :: body ();
		super.body();
		if(!uvm_config_db #(bit [7:0]):: get (null,get_full_name(),"bit[7:0]",ctrl))
			`uvm_fatal("cpol0cpha1lsb0","Cannot able to get ctrl variable")
		
		repeat(1)

		begin
			
		
		data1 = ctrl;
		data2 = 8'b00011000;
		data3 = 8'b00010001;
	
		req = APB_txn :: type_id :: create ("APB_txn");
		
		
		start_item(req);
		
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b000; PWDATA_I  == data1 ;});
		
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha1lsb0 sequence for address 000 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);



		start_item(req);
        
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b001; PWDATA_I  == data2 ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha1lsb0 sequence for address 001 %s",req.sprint()),UVM_LOW)
				
		finish_item(req);
		


		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I== 1;PADDR_I == 3'b010; PWDATA_I  == data3 ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha1lsb0 sequence for address 010 %s",req.sprint()),UVM_LOW)		
				
		finish_item(req);	



		start_item(req);
		
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b101; PWDATA_I  == 8'hAB ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol0cpha1lsb0 sequence for address 101 %s",req.sprint()),UVM_LOW)		
				
		finish_item(req);

		end
		
	endtask	
	
	
	

class cpol1cpha0lsb0 extends APB_sequence;

	`uvm_object_utils(cpol1cpha0lsb0)	
	
	
	bit [7:0]ctrl;

	bit [7:0]data1;

	bit [7:0]data2;

	bit [7:0]data3;


	extern function new (string name = "cpol1cpha0lsb0");

	extern task body();

endclass


	function cpol1cpha0lsb0 :: new (string name = "cpol1cpha0lsb0");
		super.new (name);
	endfunction


	task cpol1cpha0lsb0 :: body ();
		super.body();
		if(!uvm_config_db #(bit [7:0]):: get (null,get_full_name(),"bit[7:0]",ctrl))
			`uvm_fatal("cpol1cpha0lsb0","Cannot able to get ctrl variable")
		
		repeat(1)

		begin
		data1 = ctrl;
		data2 = 8'b00011000;
		data3 = 8'b00010001;
	
		req = APB_txn :: type_id :: create ("APB_txn");
		
		
		start_item(req);
		
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b000; PWDATA_I  == data1 ;});
		
		`uvm_info(get_type_name(),$sformatf("The cpol1cpha0lsb0 sequence for address 000 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);

		
		
		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b001; PWDATA_I  == data2 ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol1cpha0lsb0 sequence for address 001 %s",req.sprint()),UVM_LOW)	
				
		finish_item(req);
		
		
		
		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I== 1;PADDR_I == 3'b010; PWDATA_I  == data3 ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol1cpha0lsb0 sequence for address 010 %s",req.sprint()),UVM_LOW)		
				
		finish_item(req);	

		
		
		start_item(req);
		
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b101; PWDATA_I  == 8'hAB ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol1cpha0lsb0 sequence for address 101 %s",req.sprint()),UVM_LOW)		
				
		finish_item(req);

		end
		
	endtask	
	
	
	

class cpol1cpha1lsb0 extends APB_sequence;

	`uvm_object_utils(cpol1cpha1lsb0)	
	
	
	bit [7:0]ctrl;

	bit [7:0]data1;

	bit [7:0]data2;

	bit [7:0]data3;


	extern function new (string name = "cpol1cpha1lsb0");

	extern task body();

endclass


	function cpol1cpha1lsb0 :: new (string name = "cpol1cpha1lsb0");
		super.new (name);
	endfunction


	task cpol1cpha1lsb0 :: body ();
		super.body();
		if(!uvm_config_db #(bit [7:0]):: get (null,get_full_name(),"bit[7:0]",ctrl))
			`uvm_fatal("cpol1cpha1lsb0","Cannot able to get ctrl variable")

		repeat(1)

		begin
		
		data1 = ctrl;
		data2 = 8'b00011000;
		data3 = 8'b00010001;
	
		req = APB_txn :: type_id :: create ("APB_txn");
		
		
		start_item(req);
		
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I ==1; PADDR_I == 3'b000; PWDATA_I  == data1 ;});
		
		`uvm_info(get_type_name(),$sformatf("The cpol1cpha1lsb0 sequence for address 000 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);



		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b001; PWDATA_I  == data2 ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol1cpha1lsb0 sequence for address 001 %s",req.sprint()),UVM_LOW)
				
		finish_item(req);
		


		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I==1;PADDR_I == 3'b010; PWDATA_I  == data3 ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol1cpha1lsb0 sequence for address 010 %s",req.sprint()),UVM_LOW)
				
		finish_item(req);	



		start_item(req);
		
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b101; PWDATA_I  == 8'hAB ;});
                
		`uvm_info(get_type_name(),$sformatf("The cpol1cpha1lsb0 sequence for address 101 %s",req.sprint()),UVM_LOW)		
				
		finish_item(req);

		end
		
	endtask	
		
		

class low_power_mode extends APB_sequence;

	`uvm_object_utils(low_power_mode)	
	
	
	bit [7:0]ctrl;

	bit [7:0]data1;

	bit [7:0]data2;

	bit [7:0]data3;


	extern function new (string name = "low_power_mode");

	extern task body();

endclass


	function low_power_mode :: new (string name = "low_power_mode");
		super.new (name);
	endfunction


	task low_power_mode :: body ();
		super.body();
		if(!uvm_config_db #(bit [7:0]):: get (null,get_full_name(),"bit[7:0]",ctrl))
			`uvm_fatal("low_power_mode","Cannot able to get ctrl variable")

		repeat(1)

		begin
		
		data1 = ctrl;
		data2 = 8'b00011000;
		data3 = 8'b00010001;
	
		req = APB_txn :: type_id :: create ("APB_txn");
		
		start_item(req);
		
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I ==1; PADDR_I == 3'b000; PWDATA_I  == data1 ;});
		
		`uvm_info(get_type_name(),$sformatf("The lowpowermode sequence for address 000 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);



		start_item(req);
        
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b001; PWDATA_I  == data2 ;});
                
		`uvm_info(get_type_name(),$sformatf("The lowpowermode sequence for address 001 %s",req.sprint()),UVM_LOW)		
				
		finish_item(req);


		
		start_item(req);
                
		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I==1;PADDR_I == 3'b010; PWDATA_I  == data3 ;});
                
		`uvm_info(get_type_name(),$sformatf("The lowpowermode sequence for address 010 %s",req.sprint()),UVM_LOW)		
				
		finish_item(req);	




		start_item(req);

		assert(req.randomize() with {PRESET_N == 1'b1;PWRITE_I == 1; PADDR_I == 3'b101; PWDATA_I  == 8'hAB ;});
                
		`uvm_info(get_type_name(),$sformatf("The lowpowermode sequence for address 101 %s",req.sprint()),UVM_LOW)
				
		finish_item(req);

		end
		
	endtask	
	
	

class APB_read extends APB_sequence;

	`uvm_object_utils(APB_read)	
	
	
	bit [7:0]ctrl;

	bit [7:0]data1;

	bit [7:0]data2;

	bit [7:0]data3;


	extern function new (string name = "APB_read");

	extern task body();

endclass


	function APB_read :: new (string name = "APB_read");
		super.new (name);
	endfunction


	task APB_read :: body ();
		super.body();
		
		repeat(1)

		begin
		req = APB_txn :: type_id :: create ("APB_txn");
		
		start_item(req);
		
		assert(req.randomize() with {PRESET_N == 1'b1; PADDR_I == 3'b101; PWRITE_I ==1'b0 ;});
		
		`uvm_info(get_type_name(),$sformatf("The read sequence for address 101 %s",req.sprint()),UVM_LOW)
		
		finish_item(req);

		end
	endtask	
