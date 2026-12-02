class retire_monitor extends uvm_monitor;
    `uvm_component_utils(retire_monitor)

    virtual retire_if vif;
    uvm_analysis_port #(retire_item) aport;

    function new (string name = "retire_monitor", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db #(virtual retire_if)::get(this, "", "vif", vif))
            `uvm_fatal("NOVIF", "retire_if not found in config_dB");
        aport = new("aport", this);
    endfunction


    task run_phase(uvm_phase phase);

        @(vif.cb iff !vif.cb.rst);
        forever begin
            @(vif.cb)
            if (vif.cb.valid) begin
                retire_item item = retire_item::type_id::create("item");
                item.reg_write = vif.cb.reg_write;
                item.store_we = vif.cb.store_we;
                item.halt = vif.cb.halt;
                item.store_be = vif.cb.store_be;
                item.rd = vif.cb.rd;
                item.reg_data = vif.cb.reg_data;
                item.pc = vif.cb.pc;
                item.instr = vif.cb.instr;
                item.store_addr = vif.cb.store_addr;
                item.store_data = vif.cb.store_data;
                aport.write(item);
                `uvm_info("RETIRE_ITEM", item.convert2string(), UVM_HIGH);
            end
        end
    endtask
endclass
