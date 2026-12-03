interface loader_if (input clk);
    logic        rst = 1'b1;
    logic        ld_we = 1'b0;
    logic [13:0] ld_addr;
    logic [31:0] ld_wdata;

    clocking dcb @(posedge clk);
        default output #2;
        output rst, ld_we, ld_addr, ld_wdata;
    endclocking

    clocking mcb @(posedge clk);
        default input #1step;
        input rst, ld_we, ld_addr, ld_wdata;
    endclocking

    modport driv(clocking dcb, input clk);
    modport mon(clocking mcb);
endinterface