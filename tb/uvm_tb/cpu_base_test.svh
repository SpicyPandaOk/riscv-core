class cpu_base_test extends uvm_test;
    `uvm_component_utils(cpu_base_test)

    function new(string name = "cpu_base_test", uvm_component parent = null);

        super.new(name, parent);
    endfunction
endclass
