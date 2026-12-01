/*testbench view of the interface with the chip_top with the ports 
that also manages some clocking.
*/
interface cpu_if #(int DataSize = 32, int AddrSize = 24) (input wire clk);

//active high reset
logic reset = 1;

//pulse to release cpu
logic en_cpu = 1'b0;

//pulse high to freeze cpu mid program
logic halt_cpu = 1'b0;


//cpu asserted halt signal
logic cpu_halted;

logic [AddrSize - 1: 0] addr = '0;
logic [DataSize - 1: 0] wdata = '0;
logic w_en - 1'b0;
logic r_en = 1'b0;
logic [DataSize - 1:0] rdata;
logic rready;

/*
observations points from the chip top
*/

logic cpu_active;

logic dsram_en;
logic dsram_write_en;
logic [9:0]


