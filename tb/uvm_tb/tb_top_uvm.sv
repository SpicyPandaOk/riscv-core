`timescale 1ns/1ps




module tb_top_uvm();
import uvm_pkg::*;
import cpu_uvm_pkg::*;
`include "uvm_macros.svh"

logic clk, rst, halted;


always #10 clk <= ~clk;

chip_top dut (
    .clk_i(clk),
    .rst_i(rst),
    .cpu_halted_o(halted)
);

retire_if rvif (
    .clk(clk),
    .rst(rst)
);
dmem_backdoor_if dbdoor();

assign rvif.valid         = dut.cpu_i.MEM_WB_valid;
assign rvif.reg_write     = dut.cpu_i.MEM_WB_reg_write;
assign rvif.store_we      = dut.cpu_i.MEM_WB_st_we;
assign rvif.halt          = dut.cpu_i.MEM_WB_halt;
assign rvif.store_be      = dut.cpu_i.MEM_WB_st_be; 
assign rvif.rd            = dut.cpu_i.MEM_WB_rd;
assign rvif.reg_data      = dut.cpu_i.wb_data;
assign rvif.pc            = dut.cpu_i.MEM_WB_pc;
assign rvif.instr         = dut.cpu_i.MEM_WB_instr;
assign rvif.store_addr    = dut.cpu_i.MEM_WB_st_addr;
assign rvif.store_data    = dut.cpu_i.MEM_WB_st_data;


initial begin
    uvm_config_db #(virtual retire_if)::set(null, "uvm_test_top*", "vif", rvif);
    uvm_config_db #(virtual dmem_backdoor_if)::set(null, "uvm_test_top*", "dbdoor", dbdoor);
    run_test();
end

initial begin
    
    clk = 0;
    rst = 1;
    repeat (5) @(posedge clk);
    @(negedge clk) rst = 0;
    

end
endmodule