class cpu_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(cpu_scoreboard)

    uvm_analysis_imp #(retire_item, cpu_scoreboard) port;
    uvm_analysis_imp_loader #(loader_item, cpu_scoreboard) lport;
    riscv_ref_model model;
    virtual dmem_backdoor_if dbdoor;
    int compares = 0;
    int mismatch = 0;
    int mem_mismatch = 0;
    int mem_align_error = 0;
    bit halt_seen = 0;

    function new(string name = "cpu_scoreboard", uvm_component parent = null);
        super.new(name,parent);
    endfunction


    function void build_phase(uvm_phase phase);
        string prog_hex;
        
        super.build_phase(phase);
        port = new("recieving_port", this);
        lport = new("loader_port", this);
        model = new();
        if($value$plusargs("PROG=%s", prog_hex) == 0) begin
            model.reset();
            `uvm_info("NO_PROG", "program will enter through the loader", UVM_MEDIUM);
        end 
        else if(!model.init(prog_hex)) begin
            `uvm_fatal("NO_PROG", "program failed to load");
        end
        if (!uvm_config_db #(virtual dmem_backdoor_if)::get(this, "", "dbdoor", dbdoor))
            `uvm_fatal("NODBDOOR", "dmem backdoor not found in config db");

    endfunction

    function void write_loader(loader_item t);
        if(compares != 0) begin
            `uvm_error("LOADER_SWITCH", "Attemp to laod instructions after the cpu started");
        end
        model.load_word(t.word_index, t.instr_word);
    endfunction

    function void write(retire_item actual);
        int pc_e;
        int instr_e;
        int halt_e;
        int reg_write_e;
        int rd_e;
        int reg_data_e;
        int we_e;
        int store_be_e;
        int store_data_e;
        int store_addr_e;
        retire_item expected;
         if(halt_seen) begin
            `uvm_error("WRITE_AFTER_HALT", $sformatf("wrote after a halt was seen actual=%s", 
                       actual.convert2string()))
            return;
        end
        expected = model.step();
        pc_e = actual.pc != expected.pc;
        instr_e = actual.instr != expected.instr;
        halt_e = actual.halt != expected.halt;
        reg_write_e = (actual.reg_write && actual.rd != 0) ^ (expected.reg_write && expected.rd != 0);
        rd_e = (actual.reg_write && actual.rd != 0) ? actual.rd != expected.rd : 0;
        reg_data_e = (actual.reg_write && actual.rd != 0) ? actual.reg_data != expected.reg_data : 0;
        we_e = actual.store_we != expected.store_we;
        store_be_e = (actual.store_we) ? actual.store_be != expected.store_be : 0;
        store_data_e = (actual.store_we) ? actual.store_data != expected.store_data : 0;
        store_addr_e = (actual.store_we) ? actual.store_addr[13:0] != expected.store_addr[13:0] : 0;
        if (actual.instr[6:0] == 7'b0100011) begin
            case(actual.instr[14:12])
                3'b001: if (actual.store_addr[0] != 0) begin
                    `uvm_error("STORE_MISALIGN", $sformatf("store address was misaligned pc=%0d addr=%0d", actual.pc, actual.store_addr));
                    mem_align_error++;
                end
                3'b010: if (actual.store_addr[1:0] != 0) begin
                    `uvm_error("STORE_MISALIGN", $sformatf("store address was misalignd pc=%0d addr=%0d", actual.pc, actual.store_addr));
                    mem_align_error++;
                end
            endcase
        end
        if(pc_e || instr_e || halt_e || reg_write_e || rd_e ||
           reg_data_e || we_e || store_be_e || store_data_e || store_addr_e) begin
            `uvm_error("SCOREBOARD_MISMATCH", $sformatf("mismatched values, actual=%s \n expected=%s", 
                       actual.convert2string(), expected.convert2string()));
            mismatch++;
           end
           compares++;
        if (actual.halt || expected.halt) begin
            halt_seen = 1;
        end

    endfunction

    function void check_phase(uvm_phase phase);
        int expected_mem;
        logic[31:0] actual_mem;
        super.check_phase(phase);
        if(!halt_seen) begin
            `uvm_error("CHECK", "no halt seen in program");
        end
        if(compares == 0) begin
            `uvm_error("CHECK", "no comparisons made");
        end
        for (int i = 0; i < 512; i++) begin
            expected_mem = model.check_mem(i);
            actual_mem = dbdoor.grab_mem(i);
            if (expected_mem !== actual_mem) begin
                `uvm_error("CHECK", $sformatf("expected and actual mem mismatch at word=%0d expected=%0d actual=%0d",
                             i, expected_mem, actual_mem));
                mem_mismatch++;
            end
        end
        `uvm_info("SUM", $sformatf("\n%0d INSTRUCTION COMPARES, %0d MISMATCHES %0d MEM_MISMATCHES %0d MEM_ALIGN_ERRORS", compares, mismatch, mem_mismatch, mem_align_error), UVM_LOW);
    endfunction

endclass

    
