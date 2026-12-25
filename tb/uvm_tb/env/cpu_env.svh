class cpu_env extends uvm_env;
    `uvm_component_utils(cpu_env)


    retire_agent ra;
    loader_agent la;
    cpu_scoreboard sb;
    cpu_coverage cc;


    function new(string name = "cpu_env", uvm_component parent = null);
        super.new(name,parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        ra = retire_agent::type_id::create("agent", this);
        la = loader_agent::type_id::create("loader_agent", this);
        sb = cpu_scoreboard::type_id::create("scoreboard", this);
        cc = cpu_coverage::type_id::create("coverage", this);
    endfunction


    function void connect_phase(uvm_phase phase);
        ra.mon.aport.connect(sb.port);
        ra.mon.aport.connect(cc.analysis_export);
        la.mon.aport.connect(sb.lport);
    endfunction




endclass