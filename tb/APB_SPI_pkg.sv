package APB_SPI_pkg;


import uvm_pkg :: *;

`include "uvm_macros.svh"

`include "APB_txn.sv"
`include "SPI_agent_config.sv"
`include "APB_agent_config.sv"
`include "APB_SPI_ENV_config.sv"
`include "APB_driver.sv"
`include "APB_monitor.sv"
`include "APB_sequencer.sv"
`include "APB_agent.sv"
`include "APB_sequence.sv"

`include "SPI_txn.sv"
`include "SPI_driver.sv"
`include "SPI_monitor.sv"
`include "SPI_sequencer.sv"
`include "SPI_agent.sv"
`include "SPI_sequence.sv"
`include "APB_SPI_virtual_sequencer.sv"
`include "APB_SPI_virtual_sequence.sv"
`include "APB_SPI_scoreboard.sv"
`include "APB_SPI_ENV.sv"
`include "APB_SPI_test.sv"

endpackage

