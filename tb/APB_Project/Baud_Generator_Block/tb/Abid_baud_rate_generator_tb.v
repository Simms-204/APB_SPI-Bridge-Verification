module baud_rate_generator_tb();

reg pclock, resetn; 
reg ss_i;
reg cpol,cpha;
reg spiwai_i;
reg [1:0] spi_mode_i;
reg [2:0] sppr,spr;

wire miso_recieve0_clk;
wire miso_recieve_clk;
wire mosi_recieve_clk;
wire mosi_recieve0_clk;
wire sclk;

baud_rate_generator DUT (.pclock(pclock), 
                        .resetn(resetn),
                        .ss_i(ss_i),
                        .cpol(cpol),
                        .cpha(cpha),
                        .sppr(sppr),
                        .spr(spr),
                        .sclk(sclk),
                        .spi_mode_i(spi_mode_i),
                        .spiwai_i(spiwai_i),
                        .miso_recieve0_clk(miso_recieve0_clk),
                        .miso_recieve_clk(miso_recieve_clk),
                        .mosi_recieve_clk(mosi_recieve_clk),
                        .mosi_recieve0_clk(mosi_recieve0_clk)
                        );

//Clock generation
initial pclock = 0;
always #20 pclock = ~pclock;

task initialize;
begin
    resetn = 0;
    cpol = 0;
    ss_i = 1;
    sppr = 3'b000;
    spr = 3'b000;
    spi_mode_i = 2'b00;
    spiwai_i = 0;
    cpha = 0;
end
endtask

task RESET;
begin
    @(negedge pclock); resetn = 1'b0;
    @(negedge pclock); resetn = 1'b1;
end
endtask

task run_test;  
    input [2:0] sppr_i;
    input [2:0] spr_i;
    input [63:0] divisor;
    input [1:0] spi_mode_i_i;
    input cpol_i;
    input cpha_i;

    begin
        sppr = sppr_i;
        spr  = spr_i;
        cpol = cpol_i;
        cpha = cpha_i;
        spi_mode_i = spi_mode_i_i;
        spiwai_i = 0; // Set as needed for your test
        ss_i = 0;           // select slave, clock starts
        $display("Testing divisor=%0d, sppr=%b, spr=%0b , cpol=%b, cpha=%b, spi_mode=%b", divisor, sppr, spr, cpol, cpha, spi_mode_i);
                 
    end 
endtask

initial 
begin
    initialize;
    RESET;
    
    run_test(3'b000, 3'b001,4, 2'b00, 1, 1); // divisor = 4
    #1000;

    $finish;
end
 
endmodule

