module imem_wrap #(parameter AW = 9) (
    `ifdef USE_POWER_PINS
        inout vccd1, vssd1,
    `endif
    input clk,
    input [13:0] addr,
    output [31:0] rdata,

    input ld_we,
    input [13:0] ld_addr,
    input [31:0] ld_wdata
);

`ifdef USE_SRAM_MACRO

    sky130_sram_2kbyte_1rw1r_32x512_8
    `ifndef SYNTHESIS
        #(.VERBOSE(0))
    `endif
    u_sram (
        `ifdef USE_POWER_PINS
        .vccd1(vccd1), .vssd1(vssd1),
        `endif

        .clk0(clk), .csb0(~ld_we), .web0(~ld_we), .wmask0(4'b1111),
        .addr0(ld_addr[AW+1:2]), .din0(ld_wdata), .dout0(),

    .clk1(clk), .csb1(ld_we), .addr1(addr[AW+1:2]), .dout1(rdata)
    );
    initial $display("%m: using sky130 SRAM MACRO");
`else 
    logic [31:0] mem [0:(1<<AW) - 1];
    logic [31:0] rdata_q;
    always_ff @(posedge clk) begin
        if (ld_we) mem[ld_addr[AW+1:2]] <= ld_wdata;
        rdata_q <= mem[addr[AW+1:2]];
    end
    assign rdata = rdata_q;
    initial $display("%m: using behavioral memory");

    

`endif
`ifndef SYNTHESIS
    initial begin
        string prog;
        if ($value$plusargs("PROG=%s", prog)) begin
            `ifdef USE_SRAM_MACRO
                $readmemh(prog, u_sram.mem);
            `else 
                $readmemh(prog, mem);
            `endif
        end
    end

`endif

endmodule