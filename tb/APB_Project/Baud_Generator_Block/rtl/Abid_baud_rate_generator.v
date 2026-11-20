module baud_rate_generator(
    input pclock, resetn,
    input ss_i, 
    input cpol,cpha,
    input spiwai_i,
    input [1:0]spi_mode_i,
    input [2:0] sppr,spr,

    output reg miso_recieve_clk,
    output reg miso_recieve0_clk,
    output reg mosi_recieve_clk,
    output reg mosi_recieve0_clk,
    output reg sclk
 );

 wire [11:0] baud_rate_divisor;
 wire pre_sclock;
 reg [11:0] count;
 reg cpol_idle; // Store the idle state of cpol
 wire terminal_count; // Indicates when count reaches terminal value
 wire terminal_count_2; // Indicates when count reaches terminal value for mosi clock generation

 localparam RUN = 2'b00;
 localparam WAIT =2'b01;
 localparam STOP =2'b10;


 assign pre_sclock = (cpol) ? 1'b1 : 1'b0;
 assign baud_rate_divisor = ({1'b0,sppr + 1'b1}) << (spr +1);
 assign terminal_count = (count == (baud_rate_divisor/2) - 1);
 assign terminal_count_2 = (count == (baud_rate_divisor/2) - 2);

//State machine for SPI clock generation
 always @(posedge pclock, negedge resetn) 
 begin
 
    if (~resetn)
    begin
        count <= 11'd0;
        cpol_idle <= cpol; // Sample cpol at reset
        sclk <= cpol;      // Set sclk to the sampled idle state
    end
    else
    begin
        if (terminal_count)
        begin
            sclk <= ~sclk;
            count <= 0;
        end
        else
            count <= count + 1;
    end
 end

//MISO receive clock generation
always @(posedge pclock, negedge resetn)
 begin
    if(~resetn)
    begin
        miso_recieve_clk <= 0;
        miso_recieve0_clk <= 0;
    end
    // SPI Mode 0/3: Sample on rising edge (CPOL=0, CPHA=0) or (CPOL=1, CPHA=1)
    //Sampling rising edge 
    else if ((cpol && cpha) || (!cpol && !cpha))
    begin
        // Sampling rising edge
        if (sclk == 1'b0)
        begin
            if (terminal_count)
                miso_recieve_clk <= 1'b1;
            else 
                miso_recieve_clk <= 1'b0;
        end
        else
            miso_recieve_clk <= 1'b0;
        // Sampling falling edge 
        if (sclk == 1'b1)
        begin
            if (terminal_count)
                miso_recieve0_clk <= 1'b1;
            else
                miso_recieve0_clk <= 1'b0;
        end
        else
            miso_recieve0_clk <= 1'b0;  
    end

    // SPI Mode 1/2: Sample on falling edge (CPOL=0, CPHA=1) or (CPOL=1, CPHA=0)
    else if ((cpol && !cpha) || (!cpol && cpha))        
    begin
        // Sampling falling edge
        if (sclk == 1'b1)
        begin
            if (terminal_count)
                miso_recieve_clk <= 1'b1;
            else 
                miso_recieve_clk <= 1'b0;
        end
        else
            miso_recieve_clk <= 1'b0;
        // Sampling rising edge 
        if (sclk == 1'b0)
        begin
            if (terminal_count)
                miso_recieve0_clk <= 1'b1;
            else
                miso_recieve0_clk <= 1'b0;
        end
        else
            miso_recieve0_clk <= 1'b0;  
    end

    else  
    begin
        miso_recieve_clk <= 1'b0;
        miso_recieve0_clk <= 1'b0;
    end
 end

// MOSI receive clock generation 
always @(posedge pclock, negedge resetn)
 begin
    if(~resetn)
    begin
        mosi_recieve_clk <= 0;
        mosi_recieve0_clk <= 0;
    end
    // SPI Mode 0/3: Sample on rising edge (CPOL=0, CPHA=0) or (CPOL=1, CPHA=1)
    else if ((cpol && cpha) || (!cpol && !cpha))
    begin
        // Sampling rising edge
        if (sclk == 1'b0)
        begin
            if (terminal_count_2)
                mosi_recieve_clk <= 1'b1;
            else 
                mosi_recieve_clk <= 1'b0;
        end
        else
            mosi_recieve_clk <= 1'b0;
        // Sampling falling edge 
        if (sclk == 1'b1)
        begin
            if (terminal_count_2)
                mosi_recieve0_clk <= 1'b1;
            else
                mosi_recieve0_clk <= 1'b0;
        end
        else
            mosi_recieve0_clk <= 1'b0;  
    end

    // SPI Mode 1/2: Sample on falling edge (CPOL=0, CPHA=1) or (CPOL=1, CPHA=0)
    else if ((cpol && !cpha) || (!cpol && cpha))        
    begin
        // Sampling falling edge
        if (sclk == 1'b1)
        begin
            if (terminal_count_2)
                mosi_recieve0_clk <= 1'b1;
            else 
                mosi_recieve0_clk <= 1'b0;
        end
        else
            mosi_recieve_clk <= 1'b0;
        // Sampling rising edge 
        if (sclk == 1'b0)
        begin
            if (terminal_count_2)
                mosi_recieve_clk <= 1'b1;
            else
                mosi_recieve_clk <= 1'b0;
        end
        else
            mosi_recieve0_clk <= 1'b0;  
    end

    else  
    begin
        mosi_recieve_clk <= 1'b0;
        mosi_recieve0_clk <= 1'b0;
    end
 end

endmodule 