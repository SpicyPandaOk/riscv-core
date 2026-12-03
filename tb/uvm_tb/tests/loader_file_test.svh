class loader_file_test extends cpu_base_test;
    `uvm_component_utils(loader_file_test)

    function new(string name = "loader_file_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual task load_program();
        loader_file_seq seq = loader_file_seq::type_id::create("seq");
        seq.start(env.la.sqr);
    endtask
endclass
