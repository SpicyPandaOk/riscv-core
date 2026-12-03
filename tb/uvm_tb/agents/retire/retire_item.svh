class retire_item extends uvm_sequence_item;
    `uvm_object_utils(retire_item)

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


    function new(string name = "retire_item");
        super.new(name);
    endfunction

    function string convert2string();
        return $sformatf("pc=%08h instr=%08h halt=%b %s",
                        pc, instr, halt,
                        (reg_write && rd != 0) ? $sformatf("x%0d <= %0d",
                        rd, $signed(reg_data)) : "" );
    endfunction


endclass