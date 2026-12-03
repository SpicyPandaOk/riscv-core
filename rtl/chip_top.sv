module chip_top(
    input logic clk_i,
    input logic rst_i,
    input logic imem_ld_we,
    input logic [13:0] imem_ld_addr,
    input logic [31:0] imem_ld_wdata,
    output logic cpu_halted_o
);


logic dmem_we, dmem_re;
logic halted;

logic [3:0] dmem_be;

logic [13:0] dmem_addr;
logic [13:0] imem_addr;

logic [31:0] dmem_wdata;
logic [31:0] dmem_rdata;
logic [31:0] imem_rdata;


cpu cpu_i (
    .clk(clk_i),
    .rst(rst_i),
    .imem_rdata(imem_rdata),
    .imem_addr(imem_addr),
    .dmem_rdata(dmem_rdata),
    .dmem_addr(dmem_addr),
    .dmem_wdata(dmem_wdata),
    .dmem_we(dmem_we),
    .dmem_re(dmem_re),
    .dmem_be(dmem_be),
    .halted(halted)
);

dmem_wrap dmem (
    .clk(clk_i),
    .addr(dmem_addr),
    .wdata(dmem_wdata),
    .we(dmem_we),
    .re(dmem_re),
    .be(dmem_be),
    .rdata(dmem_rdata)
);

imem_wrap imem (
    .clk(clk_i),
    .addr(imem_addr),
    .rdata(imem_rdata),
    .ld_we(imem_ld_we),
    .ld_addr(imem_ld_addr),
    .ld_wdata(imem_ld_wdata)
);


assign cpu_halted_o = halted;
endmodule

