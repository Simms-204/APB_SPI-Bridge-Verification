module SPI_SHIFTER(input PCLK,
                   input PRESET_N,
                   input ss_i,
                   input send_data_i,
                   input lsbfe_i,
                   input cpha,
                   input cpol,
                   input miso_receive_sclk_i,
                   input miso_receive_sclk0_i,
                   input mosi_send_sclk_i,
                   input mosi_send_sclk0_i,
                   input [7:0]data_mosi,
                   input miso_i,
                   input receive_data_i,
                   output reg mosi_o,
                   output reg [7:0]data_miso_o);



           reg[7:0]shift_register; // MOSI data comes here
           reg[7:0]temp_reg;

           reg [2:0]count;   // MOSI Shifting (LSB/MSB first)
           reg[2:0]count1;

           reg[2:0]count2;      //MISO Shifting (LSB/MSB first)
           reg[2:0]count3;



           always@(posedge PCLK,negedge PRESET_N)
           begin
                   if(!PRESET_N)
                           begin
                           shift_register <= 0;
                           temp_reg <= 0;
                           end
                   /*else if(send_data_i)
                           begin
                           shift_register <= data_mosi;
                           temp_reg <= 0;
                           end
                   else if(receive_data_i)
                           data_miso_o <= temp_reg;*/
                           
                     else
                     	begin
                     		if(send_data_i)
                     			begin
                     				shift_register <= data_mosi;
                           			temp_reg <= 0;
                     			end
                     	end


           end
           
           always@(*)// assigning temp_reg to data_miso must be combinational
           	begin
           	if(receive_data_i)
           		begin
           		data_miso_o = temp_reg;
           		end
           	end
           		

//***************************************************************************************************************************************************************************************************
// ALWAYS LOGIC FOR NEGEDGE SCLOCK AND POSEDGE MOSI

//*****************************************************************************************************************************************************************************************************
           always@(posedge PCLK,negedge PRESET_N)
           begin
                   if(!PRESET_N)
                   begin
                           mosi_o <= 0;
                           count <= 3'd0;
                           count1 <= 3'd7;
                   end
                   else
                   begin
                           if(~ss_i && ((!cpha && cpol) || (cpha && !cpol)))
                                   begin
                                        if(lsbfe_i == 1'b1)
                                        begin
                                                if(count <= 3'b111)
                                                begin
                                                        if(mosi_send_sclk0_i == 1)
                                                        begin
                                                                mosi_o <= shift_register[count];
                                                                count <= count + 1'b1;
                                                        end
                                                end
                                                else
                                                        begin
                                                                mosi_o <= 0;
                                                                count <= 0;
                                                        end
                                        end
                                        else
                                                begin
                                                        if(count1 >= 0)
                                                        begin
                                                                if(mosi_send_sclk0_i == 1)
                                                                        begin
                                                                                mosi_o <= shift_register[count1];
                                                                                count1 <= count1 - 1'b1;
                                                                        end
                                                        end
                                                        else
                                                                begin
                                                                mosi_o <= 0;
                                                                count1 <= 3'b111;
                                                                end

                                                end

                                   end

                        else if(~ss_i && ((!cpha && !cpol) || (cpha && cpol)))
                                   begin
                                        if(lsbfe_i == 1'b1)
                                        begin
                                                if(count <= 3'b111)
                                                begin
                                                        if(mosi_send_sclk_i == 1'b1)
                                                        begin
                                                                mosi_o <= shift_register[count];
                                                                count <= count + 1'b1;
                                                        end
                                                end
                                                else
                                                        begin
                                                                mosi_o <= 0;
                                                                count <= 0;
                                                        end
                                        end
                                        else
                                                begin
                                                        if(count1 >= 0)
                                                        begin
                                                                if(mosi_send_sclk_i == 1'b1)
                                                                        begin
                                                                                mosi_o <= shift_register[count1];
                                                                                count1 <= count1 - 1'b1;
                                                                        end
                                                        end
                                                        else
                                                                begin
                                                                mosi_o <= 0;
                                                                count1 <= 3'b111;
                                                                end

                                                end

                                   end

                   end


        end


//*****************************************************************************************************************************************************************************************************

// ALWAYS LOGIC FOR POSEDGE AND NEGEDGE SCLOCK MISO RECEIVE

//*****************************************************************************************************************************************************************************************************

           always@(posedge PCLK,negedge PRESET_N)
           begin
                   if(!PRESET_N)
                   begin
                           temp_reg<= 0;
                           count2 <= 3'd0;
                           count3 <= 3'd7;
                           data_miso_o <=0;
                   end
                   else
                   begin
                           if(~ss_i && ((!cpha && cpol) || (cpha && !cpol)))
                                   begin
                                        if(lsbfe_i == 1'b1)
                                        begin
                                                if(count2 <=7)
                                                begin
                                                        if(miso_receive_sclk0_i == 1)
                                                        begin
                                                                temp_reg[count2] <= miso_i;
                                                                count2 <= count2 + 1'b1;
                                                        end
                                                end
                                                else
                                                        begin
                                                                
                                                                count2 <= 0;
                                                        end
                                        end
                                        else
                                                begin
                                                        if(count3 >= 0)
                                                        begin
                                                                if(miso_receive_sclk0_i == 1)
                                                                        begin
                                                                                temp_reg[count3] <= miso_i;
                                                                                count3 <= count3 - 1'b1;
                                                                        end
                                                        end
                                                        else
                                                                begin

                                                                count3 <= 7;
                                                                end

                                                end

                                   end

                        else if(~ss_i && ((!cpha && !cpol) || (cpha && cpol)))
                                   begin
                                        if(lsbfe_i == 1'b1)
                                        begin
                                                if(count2 <=7)
                                                begin
                                                        if(miso_receive_sclk_i == 1)
                                                        begin
                                                                temp_reg[count2]
                                                                <= miso_i;
                                                                count2 <= count2 + 1'b1;
                                                        end
                                                end
                                                else
                                                        begin

                                                                count2 <= 0;
                                                        end
                                        end
                                        else
                                                begin
                                                        if(count3 >= 0)
                                                        begin
                                                                if(miso_receive_sclk_i == 1)
                                                                        begin
                                                                                temp_reg[count3] <= miso_i;
                                                                                count3 <= count3 - 1'b1;
                                                                        end
                                                        end
                                                        else
                                                                begin

                                                                count3 <= 7;
                                                                end

                                                end

                                   end

                   end


        end


endmodule
