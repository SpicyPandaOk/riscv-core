class loader_file_seq extends uvm_sequence #(loader_item);
    `uvm_object_utils(loader_file_seq)

    function new (string name = "loader_file_seq");
        super.new(name);
    endfunction

    task body();
        logic [31:0] words [512];
        int count = 0;
        int fd;
        string path;
        if (!$value$plusargs("LOAD_HEX=%s", path))
            `uvm_fatal("NO_HEX", "no load hex path provided");
        
        fd = $fopen(path, "r");
        if (fd == 0) begin
            `uvm_fatal("FILE_ERROR", "failed to open file");
        end

        $fclose(fd);
        
        $readmemh(path, words);
        
        for(int i = 0; i < 512; i++) begin
            loader_item item = loader_item::type_id::create("item");
            start_item(item);
            item.word_index = i;
            item.instr_word = words[i];
            finish_item(item);
            count++;
            if ($isunknown(words[i])) begin
                break;
            end
        end
        if (count == 0) begin
            `uvm_error("EMPTY_FILE", "count was zero for instructions in file");
        end
        `uvm_info("LOAD_INFO", $sformatf("loaded %0d instructios", count), UVM_HIGH);
    endtask
endclass
