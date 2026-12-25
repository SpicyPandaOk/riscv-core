class rand_program_seq extends uvm_sequence #(loader_item);
    `uvm_object_utils(rand_program_seq)


    cpu_instr_item prog[$];

    function new (string name = "rand_program_seq");
        super.new(name);
    endfunction

    function void add(op_e o, int d, int s1 = 0, int s2 = 0, int im = 0);
        cpu_instr_item it = cpu_instr_item::type_id::create("it");
        it.op = o;
        it.rd = d;
        it.rs1 = s1;
        it.rs2 = s2;
        it.imm = im;
        it.imm20 = $urandom;
        prog.push_back(it);
    endfunction

    function void add_setup();
        add(ADDI, 31, 0, 0, -1);
        add(ADDI, 30, 0, 0, 1);
        add(SLLI, 30, 30, 0, 31);
        add(XORI, 29, 30, 0, -1);
        for (int r = 24; r <= 28; r++) begin
            add(LUI, r);
            add(ADDI, r, r, 0, $urandom_range(1, 2047));
        end
        add(DIV, 5, 30, 31);
        add(REM, 6, 30, 31);
    endfunction

    task body();
        int len;
        cpu_instr_item instr;

        if (!$value$plusargs("PROG_LEN=%d", len)) len = 495;

        prog.delete();
        add_setup();
        if (len + 1 > 512) begin
            `uvm_fatal("RAND_LENGTH", $sformatf("random test length was too long at %0d words", len));
        end

        repeat (len) begin
            instr = cpu_instr_item::type_id::create("instr");
            if(!instr.randomize())
                `uvm_fatal("RANDOM_FAIL", "randomized instruction attempt failed");
            prog.push_back(instr);
        end

        foreach (prog[i]) begin
            `uvm_info("RAND_INSTR_INFO", $sformatf("inst_number=%0d instr=%s", i, prog[i].asm()), UVM_HIGH);
            send_word(i, prog[i].encode());
        end
        send_word(prog.size(), 32'h00100073);

    endtask

    task send_word(int index, logic[31:0] word);
        loader_item item = loader_item::type_id::create("item");
        start_item(item);
        item.word_index = index;
        item.instr_word = word;
        finish_item(item);
    endtask


endclass
