module SPI_Slave_select_tb();
        reg pclk,
            presetn,
            master_i,
            send_data_i,
            spiswai_i;
         reg [1:0]spi_mode_i;
         reg [11:0]baudratedivisor;

        wire ss_o,tip_o,receive_data_o;


        SPI_Slave_select DUT (pclk,
            presetn,
            master_i,
            send_data_i,
            spiswai_i,
            spi_mode_i,
            baudratedivisor,
            ss_o,tip_o,receive_data_o);


        always
        begin
                pclk = 1'b1;
                #5;
                pclk = ~pclk;
                #5;
        end


        task rst_dut;
                begin
                        @(negedge pclk)
                        presetn <= 1'b0;
                        @(negedge pclk)
                        presetn <= 1'b1;
                end
        endtask
        /*task stimulus(input [1:0]spimode,[11:0]Baudratedivisor);
                begin
                        @(negedge pclk)
                        master_i = 1'b1;
                        send_data_i = 1'b1;
                        spiswai_i = 1'b0;
                        spi_mode_i = spimode;
                        baudratedivisor = Baudratedivisor;

                end
        endtask*/

                initial
                begin
                rst_dut;

                //stimulus(2'b00,12'd2);
                master_i = 1'b1;
                        spiswai_i = 1'b0;
                        spi_mode_i = 2'b00;
                        baudratedivisor = 12'd4;
                        send_data_i = 1'b1;
                        #10;
                send_data_i = 1'b0;
                #1200;

                $finish;

                end
                endmodule
