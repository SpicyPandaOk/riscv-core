class riscv_ref_model;
    function int init(string hex_path);
        return ref_init(hex_path);
    endfunction
    
    function int check_mem(int index);
        return ref_check_mem(index);
    endfunction

    function retire_item step();
        retire_item svri;
        int unsigned pc;
        int unsigned instr;
        int reg_write;
        int unsigned rd;
        int reg_data;
        int st_en;
        int unsigned st_addr;
        int unsigned st_data;
        int unsigned st_be;
        int halt;
        ref_step(pc, instr, reg_write, rd, reg_data,
                 st_en, st_addr, st_data, st_be, halt);
        svri = retire_item::type_id::create("retire_item");
        svri.pc = pc;
        svri.instr = instr;
        svri.reg_write = reg_write;
        svri.rd = rd[4:0];
        svri.reg_data = reg_data;
        svri.store_we = st_en;
        svri.store_addr = st_addr;
        svri.store_data = st_data;
        svri.store_be = st_be[3:0];
        svri.halt = halt;
        return svri;
    endfunction

    function int reset();
        return ref_reset();
    endfunction

    function void load_word(int word_index, unsigned int instr_word);
        ref_load_word(word_index, instr_word);
    endfunction
endclass
