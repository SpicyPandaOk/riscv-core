interface retire_if (input logic clk, rst);


    logic        valid;
    logic        reg_write;
    logic        store_we;
    logic        halt;
    logic [3:0]  store_be;
    logic [4:0]  rd;
    logic [31:0] reg_data;
    logic [31:0] pc;
    logic [31:0] instr;
    logic [31:0] store_addr;
    logic [31:0] store_data;
    

    clocking cb @(posedge clk);
        default input #1step;
        input valid, reg_write, store_we, store_be,
              rd, reg_data, pc, instr, store_addr,
              store_data, rst, halt;
    endclocking

    modport mon(clocking cb, input rst);
endinterface


