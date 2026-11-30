module chip_top(
    input logic clk_i,
    input logic rst_i,
    output logic cpu_halted_o
);


logic dmem_we, dmem_re;

logic [3:0] dmem_be;

logic [13:0] dmem_addr;

logic [31:0] dmem_wdata;
logic [31:0] dmem_rdata


cpu dut (
    .clk(clk_i),
    .rst(rst_i),
    .imem_rdata(),
    .imem_addr(),
    .dmem_rdata(dmem_rdata),
    .dmem_addr(dmem_addr),
    .dmem_wdata(dmem_wdata),
    .dmem_we(dmem_we),
    .dmem_re(dmem_re),
    .dmem_be(dmem_be)
)

dmem_wrapper dmem (
    .clk(clk_i),
    .addr(dmem_addr),
    .wdata(dmem_wdata),
    .we(dmem_we),
    .re(dmem_re),
    .be(dmem_be),
    .rdata(dmem_rdata)
)
endmodule

