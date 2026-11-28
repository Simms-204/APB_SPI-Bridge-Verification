/*******************************************************************************************************************************************

file name = APB_SPI_virtual_sequence.sv



Author = Simhadri M H



version = 


*******************************************************************************************************************************************/



class APB_SPI_virtual_sequence extends uvm_sequence #(uvm_sequence_item);



	`uvm_object_utils(APB_SPI_virtual_sequence)


	APB_SPI_virtual_sequencer APB_SPI_virtual_seqrh; 	// Handle for the virtual sequencer

	APB_sequencer APB_seqrh;				// Handle for APB_sequencer

	SPI_sequencer SPI_seqrh;				// Handle for  SPI_sequencer
	
	reset_sequence rst_APB_seqs;				// APB_reset sequence	

	cpol0cpha0lsb1 cpol0cpha0lsb1_seqs;

	cpol0cpha1lsb1 cpol0cpha1lsb1_seqs;

	cpol1cpha0lsb1 cpol1cpha0lsb1_seqs;

	cpol1cpha1lsb1 cpol1cpha1lsb1_seqs;

        cpol0cpha0lsb0 cpol0cpha0lsb0_seqs;

        cpol0cpha1lsb0 cpol0cpha1lsb0_seqs;

        cpol1cpha0lsb0 cpol1cpha0lsb0_seqs;

        cpol1cpha1lsb0 cpol1cpha1lsb0_seqs;

	APB_read APB_rdh;

	low_power_mode lpwrmdh;

	SPI_sequence1 SPI_seqh;

	extern function new (string name = "APB_SPI_virtual_sequence");

	extern task body();


endclass


	function APB_SPI_virtual_sequence :: new (string name = "APB_SPI_virtual_sequence");

		super.new (name);

	endfunction


	task APB_SPI_virtual_sequence :: body();

		if(!$cast(APB_SPI_virtual_seqrh,m_sequencer))

                        begin
                                `uvm_fatal(get_type_name(),"Not able to cast m_sequencer of APB_SPI_virtual_sequence to virtual sequencer ")
                        end

		APB_seqrh = APB_SPI_virtual_seqrh.apb_seqrh;
	
		SPI_seqrh = APB_SPI_virtual_seqrh.spi_seqrh; 

	endtask			


class reset_vseq extends APB_SPI_virtual_sequence;

	`uvm_object_utils(APB_SPI_virtual_sequence)

	extern function new (string name = "reset_vseq");

        extern task body();

endclass


function reset_vseq :: new (string name = "reset_vseq");

                super.new (name);

endfunction


task reset_vseq :: body();

	super.body();	

	reset_APB_seq = reset_sequence :: type_id :: create ("reset_APB_seq");

	APB_rdh = APB_read :: type_id :: create ("APB_rdh");

	reset_APB_seq.start(APB_seqrh);

	#200;
	
	APB_rdh.start(APB_seqrh);	

endtask

class cpol0cpha0lsb1_vseq extends APB_SPI_virtual_sequence;

	`uvm_object_utils(cpol0cpha0lsb1_vseq)

	extern function new (string name = "cpol0cpha0lsb1_vseq");

	extern task body ();

endclass

	function cpol0cpha0lsb1_vseq :: new (string name = "cpol0cpha0lsb1_vseq");

		super.new (name);

	endfunction

	task cpol0cpha0lsb1_vseq :: body ();

		super.body();

		cpol0cpha0lsb1_seqs = cpol0cpha0lsb1 :: type_id :: create ("cpol0cpha0lsb1_seqs");

		SPI_seqh = SPI_sequence1 :: type_id :: create ("SPI_seqh");

	        APB_rdh = APB_read :: type_id :: create ("APB_rdh");


		cpol0cpha0lsb1_seqs.start(APB_seqrh);

		SPI_seqh.start(SPI_seqrh);

		#200;

		APB_rdh.start(APB_seqrh); 


	endtask 

class cpol0cpha1lsb1_vseq extends APB_SPI_virtual_sequence;

        `uvm_object_utils(cpol0cpha1lsb1_vseq)

        extern function new (string name = "cpol0cpha1lsb1_vseq");

        extern task body ();

endclass

        function cpol0cpha1lsb1_vseq :: new (string name = "cpol0cpha1lsb1_vseq");

                super.new (name);

        endfunction

        task cpol0cpha1lsb1_vseq :: body ();

                super.body();

                cpol0cpha1lsb1_seqs = cpol0cpha1lsb1 :: type_id :: create ("cpol0cpha1lsb1_seqs");

                SPI_seqh = SPI_sequence1 :: type_id :: create ("SPI_seqh");

                APB_rdh = APB_read :: type_id :: create ("APB_rdh");


                cpol0cpha1lsb1_seqs.start(APB_seqrh);

                SPI_seqh.start(SPI_seqrh);

                #200;

                APB_rdh.start(APB_seqrh);


        endtask


class cpol1cpha0lsb1_vseq extends APB_SPI_virtual_sequence;

        `uvm_object_utils(cpol1cpha0lsb1_vseq)

        extern function new (string name = "cpol1cpha0lsb1_vseq");

        extern task body ();

endclass

        function cpol1cpha0lsb1_vseq :: new (string name = "cpol1cpha0lsb1_vseq");

                super.new (name);

        endfunction

        task cpol1cpha0lsb1_vseq :: body ();

                super.body();

                cpol1cpha0lsb1_seqs = cpol1cpha0lsb1 :: type_id :: create ("cpol1cpha0lsb1_seqs");

                SPI_seqh = SPI_sequence1 :: type_id :: create ("SPI_seqh");

                APB_rdh = APB_read :: type_id :: create ("APB_rdh");


                cpol1cpha0lsb1_seqs.start(APB_seqrh);

                SPI_seqh.start(SPI_seqrh);

                #200;

                APB_rdh.start(APB_seqrh);


        endtask



class cpol1cpha1lsb1_vseq extends APB_SPI_virtual_sequence;

        `uvm_object_utils(cpol1cpha1lsb1_vseq)

        extern function new (string name = "cpol1cpha1lsb1_vseq");

        extern task body ();

endclass

        function cpol1cpha1lsb1_vseq :: new (string name = "cpol1cpha1lsb1_vseq");

                super.new (name);

        endfunction

        task cpol1cpha1lsb1_vseq :: body ();

                super.body();

                cpol1cpha1lsb1_seqs = cpol1cpha1lsb1 :: type_id :: create ("cpol1cpha0lsb1_seqs");

                SPI_seqh = SPI_sequence1 :: type_id :: create ("SPI_seqh");

                APB_rdh = APB_read :: type_id :: create ("APB_rdh");


                cpol1cpha1lsb1_seqs.start(APB_seqrh);

                SPI_seqh.start(SPI_seqrh);

                #200;

                APB_rdh.start(APB_seqrh);


        endtask

class cpol0cpha0lsb0_vseq extends APB_SPI_virtual_sequence;

        `uvm_object_utils(cpol0cpha0lsb0_vseq)

        extern function new (string name = "cpol0cpha0lsb0_vseq");

        extern task body ();

endclass

        function cpol0cpha0lsb0_vseq :: new (string name = "cpol0cpha0lsb0_vseq");

                super.new (name);

        endfunction

        task cpol0cpha0lsb0_vseq :: body ();

                super.body();

                cpol0cpha0lsb0_seqs = cpol0cpha0lsb0 :: type_id :: create ("cpol0cpha0lsb0_seqs");

                SPI_seqh = SPI_sequence1 :: type_id :: create ("SPI_seqh");

                APB_rdh = APB_read :: type_id :: create ("APB_rdh");


                cpol0cpha0lsb0_seqs.start(APB_seqrh);

                SPI_seqh.start(SPI_seqrh);
 
                #200;

                APB_rdh.start(APB_seqrh);


        endtask


class cpol0cpha1lsb0_vseq extends APB_SPI_virtual_sequence;

        `uvm_object_utils(cpol0cpha1lsb0_vseq)

        extern function new (string name = "cpol0cpha1lsb0_vseq");

        extern task body ();

endclass

        function cpol0cpha1lsb0_vseq :: new (string name = "cpol0cpha1lsb0_vseq");

                super.new (name);

        endfunction

        task cpol0cpha1lsb0_vseq :: body ();

                super.body();

                cpol0cpha1lsb0_seqs = cpol0cpha1lsb0 :: type_id :: create ("cpol0cpha1lsb0_seqs");

                SPI_seqh = SPI_sequence1 :: type_id :: create ("SPI_seqh");

                APB_rdh = APB_read :: type_id :: create ("APB_rdh");


                cpol0cpha1lsb0_seqs.start(APB_seqrh);

                SPI_seqh.start(SPI_seqrh);

                #200;

                APB_rdh.start(APB_seqrh);


        endtask



class cpol1cpha0lsb0_vseq extends APB_SPI_virtual_sequence;

        `uvm_object_utils(cpol1cpha0lsb0_vseq)

        extern function new (string name = "cpol1cpha0lsb0_vseq");

        extern task body ();

endclass

        function cpol1cpha0lsb0_vseq :: new (string name = "cpol1cpha0lsb0_vseq");

                super.new (name);

        endfunction

        task cpol1cpha0lsb0_vseq :: body ();

                super.body();

                cpol1cpha0lsb0_seqs = cpol1cpha0lsb0 :: type_id :: create ("cpol1cpha0lsb0_seqs");

                SPI_seqh = SPI_sequence1 :: type_id :: create ("SPI_seqh");

                APB_rdh = APB_read :: type_id :: create ("APB_rdh");


                cpol1cpha0lsb0_seqs.start(APB_seqrh);

                SPI_seqh.start(SPI_seqrh);

                #200;

                APB_rdh.start(APB_seqrh);


        endtask


class cpol1cpha1lsb0_vseq extends APB_SPI_virtual_sequence;

        `uvm_object_utils(cpol1cpha1lsb0_vseq)

        extern function new (string name = "cpol1cpha1lsb0_vseq");

        extern task body ();

endclass

        function cpol1cpha1lsb0_vseq :: new (string name = "cpol1cpha1lsb0_vseq");

                super.new (name);

        endfunction

        task cpol1cpha1lsb0_vseq :: body ();

                super.body();

                cpol1cpha1lsb0_seqs = cpol1cpha1lsb0 :: type_id :: create ("cpol1cpha1lsb0_seqs");

                SPI_seqh = SPI_sequence1 :: type_id :: create ("SPI_seqh");

                APB_rdh = APB_read :: type_id :: create ("APB_rdh");


                cpol1cpha1lsb0_seqs.start(APB_seqrh);

                SPI_seqh.start(SPI_seqrh);

                #200;

                APB_rdh.start(APB_seqrh);


        endtask

class low_power_mod_vseqs extends APB_SPI_virtual_sequence;

        `uvm_object_utils(low_power_mode_vseqs)

        extern function new (string name = "low_power_mode_vseqs");

        extern task body ();

endclass

        function low_power_mode_vseqs :: new (string name = "low_power_mode_vseqs");

                super.new (name);

        endfunction

        task low_power_mode_vseqs :: body ();

                super.body();

               	lpwrmdh = low_power_mode :: type_id :: create ("lpwrmdh");

                SPI_seqh = SPI_sequence1 :: type_id :: create ("SPI_seqh");

                APB_rdh = APB_read :: type_id :: create ("APB_rdh");


               lpwrmdh.start(APB_seqrh);

               // SPI_seqh.start(SPI_seqrh);

                #200;

                APB_rdh.start(APB_seqrh);


        endtask

