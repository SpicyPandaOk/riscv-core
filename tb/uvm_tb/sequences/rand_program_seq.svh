class rand_program_seq extends uvm_sequence #(loader_item);
    `uvm_object_utils(rand_program_seq)

    function new (string name = "rand_program_seq");
        super.new(name);
    endfunction


    task body();
        int len;
        cpu_instr_item instr;
        loader_item item;
        loader_item ebreak;
        if (!$value$plusargs("PROG_LEN=%d", len)) len = 511;
        if (len + 1 > 512) begin
            `uvm_fatal("RAND_LENGTH", $sformatf("random test length was too long at %0d words", len));
        end

        for (int i = 0; i < len; i++) begin
            instr = cpu_instr_item::type_id::create("instr");
            if (!instr.randomize())
                `uvm_fatal("RANDOM_FAIL", "randomize function did not succeed");
            `uvm_info("RAND_INSTR_INFO", $sformatf("inst_number=%0d instr=%s", i, instr.asm()), UVM_HIGH);
            item = loader_item::type_id::create("item");
            item.word_index = i;
            item.instr_word = instr.encode();
            start_item(item);
            finish_item(item);
        end
        ebreak = loader_item::type_id::create("ebreak");
        ebreak.word_index = len;
        ebreak.instr_word = 32'h00100073;
        start_item(ebreak);
        finish_item(ebreak);
    endtask

endclass
