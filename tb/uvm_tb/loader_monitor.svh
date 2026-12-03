class loader_monitor extends uvm_monior;
    `uvm_component_utils(loader_monitor)

    virtual loader_if lvif;
    uvm_analysis_port #(loader_item) aport;

    function new(string name = "loader_monitor", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(parent);
        if (!uvm_config_db #(virtual loader_if)::get(this, "", "lvif", lvif))
            `uvm_fatal("NOLVIF", "loader_if nto found in config_db");
        aport = new ("aport", this);
    endfunction

    task run_phase(uvm_phase phase);

        @(lvif.mcb iif !lvif.mcb.rst);
        forever begin
            @(lvif.mcb);
            if (lvif.mcb.ld_we) begin
                loader_item item = loader_item::type_id::create("item");
                item.word_index = lvif.mcb.ld_addr;
                item.instr_word = lvif.mcb.ld_wdata;
                aport.write(item);
                `uvm_info("LOADER_ITEM", item.convert2string(), UVM_HIGH);
            end
        end
    endtask
endclass
