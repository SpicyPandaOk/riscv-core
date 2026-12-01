module dmem_wrap #(parameter AW = 9) (
    `ifdef USE_POWER_PINS
        inout vccd1, vssd1,
    `endif
    input clk,
    input [13:0] addr,
    input [31:0] wdata,
    input we, re,
    input [3:0] be,
    output [31:0] rdata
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
        .clk0(clk), .csb0(~(we | re)), .web0(~we), .wmask0(be),
        .addr0(addr[AW+1:2]), .din0(wdata), .dout0(rdata),
        .clk1(clk), .csb1(1'b1), .addr1('0), .dout1()
    );
    initial $display("%m: using sky130 SRAM MACRO");

`else
    logic [31:0] mem [0:(1 << AW) - 1] = '{default: '0};
    logic [31:0] rdata_q;
    always_ff @(posedge clk) begin
        for (int i = 0; i < 4; i++) begin
            if (we && be[i]) begin
                mem[addr[AW+1:2]][8 * i +: 8] <= wdata[8*i +: 8];
            end
        end
        rdata_q <= mem[addr[AW+1:2]];
    end
    assign rdata = rdata_q;
    initial $display("%m: using behavioral memory");

`endif
`ifndef SYNTHESIS
    function automatic logic  [31:0] peek(input int word);
    `ifdef USE_SRAM_MACRO
        return u_sram.mem[word];
    `else
        return mem[word];
    `endif
    endfunction
`endif
`ifndef SYNTHESIS
    initial begin
        string data_file;
        `ifdef USE_SRAM_MACRO
            foreach(u_sram.mem[i]) u_sram.mem[i] = '0;
            if ($value$plusargs("DATA=%s", data_file)) $readmemh(data_file, u_sram.mem);
        `else
            if ($value$plusargs("DATA=%s", data_file)) $readmemh(data_file, mem);
        `endif
    end
`endif
endmodule