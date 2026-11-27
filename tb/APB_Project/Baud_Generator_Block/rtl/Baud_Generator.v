
module Baud_Generator(input pclk,preset_n,spi_mode_i,spiswai,
			input [2:0]sppr_i,[2:0]spr_i,
			input cpol,cphase,ss_i,
			output reg sclk,reg miso_receive_sclk_o,
			output reg miso_receive_sclk0_o,
			output reg mosi_send_sclk_o,
			output reg mosi_send_sclk0_o);

wire [11:0]Baudratedivisor;
wire pre_sclk;
reg [11:0]count;
assign Baudratedivisor = (sppr_i + 1)*(2)**(spr_i + 1);    //Baudrate Divisor generator block
assign pre_sclk = (cpol)? 1'b1:1'b0;		// presclk assigned according to the cpol value at reset condition You can also write it as (sppr_i + 12'd1)*(12'd2 << spr_i)

always@(posedge pclk,negedge preset_n)     // sclk generation block
		begin
		if(!preset_n)
		begin
		sclk <= pre_sclk;
		count <= 0;	// assign 12'd0 not that it is wrong, just to be clear with the baudrate divisor bits
		end
		else if((spi_mode_i == 2'b00) || (spi_mode_i == 2'b01 && spiswai == 1'b0 ) && ss_i == 1'b0)	//spi_mode_i ==00 (SPI_RUN_STATE) // spi_mode_i == 01 (SPI_WAIT_STATE)
			begin
			if(count == (Baudratedivisor/2)-1)
			begin
			sclk <= ~sclk;
			count <= 0;
			end	
			else
				count <= count + 1'b1;
			
		end
		else
			begin
			sclk <= pre_sclk;
			count <=0;
			end
		end


always@(posedge pclk,negedge preset_n)
		begin
		if(!preset_n)
		begin
		miso_receive_sclk_o <= 0;
		miso_receive_sclk0_o <= 0;
		end

		else if((!cpol && cphase) || (cpol && !cphase))
		begin	
			if(sclk == 1)
			begin
				if(count == (Baudratedivisor/2)-1)
				miso_receive_sclk0_o <= 1;
				else
				miso_receive_sclk0_o <= 0;
			end
			
			else
				miso_receive_sclk0_o <= 0;
		end

		else if((!cpol && !cphase) || (cpol && cphase))
		begin	
			if(sclk == 0)
			begin
				if(count == (Baudratedivisor/2)-1)
				miso_receive_sclk_o <= 1;
				else
				miso_receive_sclk_o <= 0;
			end
			
			else
				miso_receive_sclk_o <= 0;
		end
		
		

		else 
			begin
			miso_receive_sclk_o <= 0;
			miso_receive_sclk0_o <= 0;
			end
		
		end


always@(posedge pclk,negedge preset_n)
		begin
		if(!preset_n)
		begin
		mosi_send_sclk_o <= 0;
		mosi_send_sclk0_o <= 0;
		end

		else if((!cpol && cphase) || (cpol && !cphase))
		begin	
			if(sclk == 1)
			begin
				if(count == (Baudratedivisor/2)-2)
				mosi_send_sclk0_o <= 1;
				else
				mosi_send_sclk0_o <= 0;
			end
			
			else
				mosi_send_sclk0_o <= 0;
		end

		else if((!cpol && !cphase) || (cpol && cphase))
		begin	
			if(sclk == 0)
			begin
				if(count == (Baudratedivisor/2)-2)
				mosi_send_sclk_o <= 1;
				else
				mosi_send_sclk_o <= 0;
			end
			
			else
				mosi_send_sclk_o <= 0;
		end
		
		

		else 
			begin
			mosi_send_sclk_o <= 0;
			mosi_send_sclk0_o <= 0;
			end
		
		end
endmodule



