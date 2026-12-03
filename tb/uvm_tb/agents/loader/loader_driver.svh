class loader_driver extends uvm_driver #(loader_item);
    `uvm_component_utils(loader_driver)

    virtual loader_if lvif;

    function new(string name="loader_driver", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db #(virtual loader_if)::get(this, "", "lvif", lvif))
            `uvm_fatal("NOLVIF", "loader_if not found in config_db");
        
    endfunction

    task run_phase(uvm_phase phase);
        lvif.dcb.ld_we <= 1'b0;
        forever begin
            seq_item_port.get_next_item(req);
            @(lvif.dcb);
            lvif.dcb.ld_we <= 1;
            lvif.dcb.ld_addr <= req.word_index << 2;
            lvif.dcb.ld_wdata <= req.instr_word;
            @(lvif.dcb);
            lvif.dcb.ld_we <= 0;
            seq_item_port.item_done();
        end
    endtask
endclass
            


