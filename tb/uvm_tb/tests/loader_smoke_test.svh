class loader_smoke_test extends cpu_base_test;
    `uvm_component_utils(loader_smoke_test)

    function new(string name="loader_smoke_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual task load_program();
        loader_smoke_seq seq = loader_smoke_seq::type_id::create("seq");
        seq.start(env.la.sqr);
    endtask
endclass