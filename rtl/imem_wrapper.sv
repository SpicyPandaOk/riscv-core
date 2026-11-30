module imem_wrap #(parameter AW = 9) (
    input clk,
    input [13:0] addr,
    output [31:0] rdata,

    input ld_we,
    input [13:0] ld_addr,
    input [31:0] ld_wdata
);

`ifdef USE_SRAM_MACRO
    sky130_sram_2kbyte_1rw1r_32x512_8 u_sram (
    .clk0(clk), .csb0(~ld_we), .web0(~ld_we), .wmask0(4'b1111),
    .addr0(ld_addr[AW+1:2]), .din0(ld_wdata), .dout0(),

    .clk1(clk), .csb1(1'b0), .addr1(addr[AW+1:2]), .dout1(rdata)
    );
`else 
    logic [31:0] mem [0:(1<<AW) - 1];
    logic [31:0] rdata_q;
    always_ff @(posedge clk) begin
        if (ld_we) mem[ld_addr[AW+1:2]] <= ld_wdata;
        rdata_q <= mem[addr[AW+1:2]];
    end
    assign rdata = rdata_q;

    initial begin
        string prog;
        if ($value$plusargs("PROG=%s", prog)) $readmemh(prog, mem);
`endif
endmodule