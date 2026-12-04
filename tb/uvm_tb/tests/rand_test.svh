class rand_test extends cpu_base_test;
    `uvm_component_utils(rand_test)

    function new (string name = "rand_test", uvm_component parent= null);
        super.new(name, parent);
    endfunction

    virtual task load_program();
        rand_program_seq seq = rand_program_seq::type_id::create("seq");
        seq.start(env.la.sqr);
    endtask

endclass