module Baud_Generator(input pclk,preset_n,input [1:0]spi_mode_i,input spiswai,
			input [2:0]sppr_i,input [2:0]spr_i,
			input cpol,cphase,ss_i,
			output reg sclk,output reg miso_receive_sclk_o,
			output reg miso_receive_sclk0_o,
			output reg mosi_send_sclk_o,
			output reg mosi_send_sclk0_o,
			output [11:0]Baudratedivisor);

//wire [11:0]Baudratedivisor;
wire pre_sclk;
reg [11:0]count;
assign Baudratedivisor = (sppr_i + 1)*(2)**(spr_i + 1);    //Baudrate Divisor generator block
assign pre_sclk = (cpol)? 1'b1:1'b0;			   // presclk assigned according to the cpol value at reset condition

always@(posedge pclk,negedge preset_n)     // sclk generation block
		begin
		if(!preset_n)
		begin
		sclk <= pre_sclk;
		count <= 0;
		end
		else if(((spi_mode_i == 2'b00) || (spi_mode_i == 2'b01 && spiswai == 1'b0 ) )&& ss_i == 1'b0)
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
			miso_receive_sclk_o <= 1'b0;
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
			miso_receive_sclk0_o <= 0;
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
			mosi_send_sclk_o <= 0;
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
			mosi_send_sclk0_o <= 0;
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



