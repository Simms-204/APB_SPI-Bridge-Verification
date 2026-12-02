module SPI_Slave_select(
                input pclk,
                input preset_n,
                input master_i,
                input send_data_i,
                input spiswai_i,
                input [1:0]spi_mode_i,
                input [11:0]baudratedivisor,
                output reg ss_o,
                output tip_o,
                output reg receive_data_o);

//Internal signals
reg [15:0]count_s;
wire [15:0]target_s;
reg rcv;


assign target_s = (baudratedivisor*8) ;// I am putting this to see receive bit after 64 clocl pulses
assign tip_o = ~ss_o;


always@(posedge pclk,negedge preset_n)
                begin
                        if(!preset_n)
                                begin
                                ss_o <= 1'b1;
                                count_s <= 16'h0000;
                                receive_data_o <= 1'b0;
                                end

                        else if((master_i == 1'b1) && ((spi_mode_i== 2'b00) || (spi_mode_i == 2'b01 && !spiswai_i)))
                                begin
                                        if(send_data_i == 1'b1)
                                        begin
                                                ss_o <= 1'b0;
                                                count_s <= 16'd0;
                                                rcv <= 1'b0;
                                        end
                                        else
                                                begin
                                              //  if ((ss_o == 0) && (count_s < (target_s)))
                                              //          count_s <= count_s +1'b1;
                                                  if(count_s < (target_s - 1'b1))
                                                        begin
                                                                count_s <= count_s +1'b1;
                                                                ss_o <= 1'b0;
                                                                rcv <= 1'b0;
                                                        end
                                                          
                                                  else if((count_s == target_s - 1 ))
                                                          begin
                                                          count_s <= 16'hffff;
                                                          ss_o <= 1;
                                                          rcv <= 1;
                                                          end
                                                  else
                                                                begin
                                                                ss_o <= 1'b1;
                                                                count_s <= 16'hffff;
                                                                rcv <= 1'b0;
                                                                end
                                                end
                                end

                                                  
                                                 /* else if((ss_o == 1) && (count_s == target_s + 1'b1 ))
                                                          begin
                                                          count_s <=0;

                                                          receive_data_o <= 1;
                                                          end
                                                  else if ((receive_data_o == 1) && (ss_o == 1))
                                                          receive_data_o <= 0;
                                                  else
                                                          begin
                                                          ss_o <= 1'b1;
                                                          count_s <= 16'hffff;
                                                          receive_data_o <= 1'b0;
                                                          end
                                                else if((ss_o == 0) && (count_s == target_s ))
                                                        begin
                                                        count_s <=count_s + 1'b1;
                                                        ss_o <= 1;
                                                        receive_data_o <= 1;
                                                        end
                                                else if((ss_o == 1) && (count_s == target_s + 1'b1 ))
                                                        begin
                                                        count_s <=0;

                                                        receive_data_o <= 1;
                                                        end
                                                else if ((receive_data_o == 1) && (ss_o == 1))
                                                        receive_data_o <= 0;*/
                        else
                                begin
                                        ss_o <= 1'b1;
                                        count_s <= 16'hffff;
                                        rcv <= 1'b0;
                                 end
                end

  //Generate receive data output
  always @( posedge pclk or negedge preset_n )
  begin
  
    if( !preset_n )
    begin
      receive_data_o <= 1'b0;
    end

    else begin
        receive_data_o <= rcv;
    end

  end




endmodule
