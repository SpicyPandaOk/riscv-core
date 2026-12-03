`timescale 1ns/1ps




module tb_top_uvm();
import uvm_pkg::*;
import cpu_uvm_pkg::*;
`include "uvm_macros.svh"

logic clk, halted;


always #10 clk <= ~clk;

loader_if lvif (
    .clk(clk)
);

chip_top dut (
    .clk_i(clk),
    .rst_i(lvif.rst),
    .cpu_halted_o(halted),
    .imem_ld_we(lvif.ld_we),
    .imem_ld_addr(lvif.ld_addr),
    .imem_ld_wdata(lvif.ld_wdata)
);

retire_if rvif (
    .clk(clk),
    .rst(lvif.rst)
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
    clk = 0;
    uvm_config_db #(virtual retire_if)::set(null, "uvm_test_top*", "vif", rvif);
    uvm_config_db #(virtual dmem_backdoor_if)::set(null, "uvm_test_top*", "dbdoor", dbdoor);
    uvm_config_db #(virtual loader_if)::set(null, "uvm_test_top*", "lvif", lvif);
    run_test();
end
endmodule