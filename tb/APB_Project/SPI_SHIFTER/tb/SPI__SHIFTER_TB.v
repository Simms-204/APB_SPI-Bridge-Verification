
module SPI__SHIFTER_TB();

                   reg PCLK;
                   reg PRESET_N;
                   reg ss_i;
                   reg send_data_i;
                   reg lsbfe_i;
                   reg cpha;
                   reg cpol;
                   reg miso_receive_sclk_i;
                   reg miso_receive_sclk0_i;
                   reg mosi_send_sclk_i;
                   reg mosi_send_sclk0_i;


                   reg [7:0]data_mosi;
                   reg miso_i;
                   reg receive_data_i;
                   wire mosi_o;
                   wire [7:0]data_miso_o;


                   always
                        begin
                        PCLK = 1'b1;
                        #5;
                        PCLK = ~PCLK;
                        #5;
                        end

                SPI_SHIFTER DUT(PCLK,
                                PRESET_N,
                                ss_i,
                                send_data_i,
                                lsbfe_i,
                                cpha,
                                cpol,
                                miso_receive_sclk_i,
                                miso_receive_sclk0_i,
                                mosi_send_sclk_i,
                                mosi_send_sclk0_i,
                                data_mosi,
                                miso_i,
                                receive_data_i,
                                mosi_o,
                                data_miso_o);


                task rst_dut;
                        begin
                        @(negedge PCLK)
                        PRESET_N = 1'b0;
                        @(negedge PCLK)
                        PRESET_N = 1'b1;
                        end
                endtask

                task send_data(input [7:0]data);
                        begin
                        @(negedge PCLK)
                        send_data_i = 1'b1;
                        data_mosi = data;
                        @(negedge PCLK)
                        send_data_i = 1'b0;
                        end
                endtask

                initial
                        begin
                        rst_dut;
                        ss_i = 0;
                        cpha = 1;
                        cpol = 0;
                        send_data(8'b10011001);
                        lsbfe_i = 1;
                        repeat(8)
                        begin
                        @(negedge PCLK)
                        mosi_send_sclk0_i = 1;
                        @(negedge PCLK)
                        mosi_send_sclk0_i = 0;
                        end
                        #10
                        repeat(8)
                        begin
                        @(negedge PCLK)
                        miso_receive_sclk0_i = 1;
                        miso_i = $random;
                        @(negedge PCLK)
                        miso_receive_sclk0_i = 0;
                        end
                        @(negedge PCLK)
                        receive_data_i = 1;
                        @(negedge PCLK)
                        receive_data_i = 0;
                        #100;
                        $finish;

                        end



endmodule
