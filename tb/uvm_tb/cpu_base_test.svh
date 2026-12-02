class cpu_base_test extends uvm_test;
    `uvm_component_utils(cpu_base_test)

    virtual retire_if vif;
    retire_agent agent;
    riscv_ref_model model;
    int unsigned limit = 100000;


    function new(string name = "cpu_base_test", uvm_component parent = null);

        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        string prog_hex;

        super.build_phase(phase);
        if (!uvm_config_db #(virtual retire_if)::get(this, "", "vif", vif))
            `uvm_fatal("NOVIF", "retire_if not found in config_db");
        agent = retire_agent::type_id::create("agent", this);
        model = new();
        if($value$plusargs("PROG=%s", prog_hex) == 0) begin
            `uvm_fatal("NO_PROG", "program failed to load");
        end
        model.init(prog_hex);

    endfunction

    task run_phase(uvm_phase phase);
        int cycle_counter = 0;
        int ret_instr_counter = 0;
        retire_item r;
        r = model.step();
        `uvm_info("REF", r.convert2string(), UVM_HIGH);
        r = model.step();
        `uvm_info("REF", r.convert2string(), UVM_HIGH);
        r = model.step();
        `uvm_info("REF", r.convert2string(), UVM_HIGH);
        r = model.step();
        `uvm_info("REF", r.convert2string(), UVM_HIGH);

        phase.raise_objection(this);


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
