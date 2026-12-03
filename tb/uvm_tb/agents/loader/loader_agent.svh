class loader_agent extends uvm_agent;
    `uvm_component_utils(loader_agent)

    loader_monitor mon;
    loader_driver driv;

    uvm_sequencer #(loader_item) sqr;
    function new(string name="loader_agent", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        mon = loader_monitor::type_id::create("mon", this);
        driv = loader_driver::type_id::create("driv", this);
        sqr = uvm_sequencer #(loader_item)::type_id::create("sqr", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        driv.seq_item_port.connect(sqr.seq_item_export);
    endfunction
endclass