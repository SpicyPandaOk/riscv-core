class cpu_base_test extends uvm_test;
    `uvm_component_utils(cpu_base_test)

    virtual retire_if vif;
    virtual loader_if lvif;
    cpu_env env;
    int unsigned limit = 100000;


    function new(string name = "cpu_base_test", uvm_component parent = null);

        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);
        if (!uvm_config_db #(virtual retire_if)::get(this, "", "vif", vif))
            `uvm_fatal("NOVIF", "retire_if not found in config_db");
        if (!uvm_config_db #(virtual loader_if)::get(this, "", "lvif", lvif))
            `uvm_fatal("NOLVIF", "loader_if not found in config_db");
        env = cpu_env::type_id::create("env", this);

    endfunction

    virtual task load_program();
    endtask

    
    task run_phase(uvm_phase phase);
        int cycle_counter = 0;
        int ret_instr_counter = 0;
        phase.raise_objection(this);
        load_program();

        repeat (5) @(lvif.dcb);
        lvif.dcb.rst <= 1'b0;

        @(vif.cb iff !vif.cb.rst);
        forever begin
            @(vif.cb);
            cycle_counter++;
            if (vif.cb.valid) begin
                ret_instr_counter++;
            end
            if (vif.cb.halt) begin 
                break;
            end

            if(cycle_counter == limit) begin
                `uvm_error("TIMEOUT", $sformatf("timed out at pc=%08h instr=%08h", vif.cb.pc, vif.cb.instr));
                break;
            end
        end
        repeat (5) @(vif.cb);
        `uvm_info("TOTAL", $sformatf("cycles=%0d retired instructions=%0d", cycle_counter, ret_instr_counter), UVM_LOW);

        phase.drop_objection(this);
    endtask
endclass
