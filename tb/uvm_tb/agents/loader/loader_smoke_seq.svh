class loader_smoke_seq extends uvm_sequence #(loader_item);
    `uvm_object_utils(loader_smoke_seq)

    function new(string name = "loader_smoke_seq");
        super.new(name);
    endfunction

    task  body();
        for (int i = 500; i < 503; i++) begin
            loader_item req = loader_item::type_id::create("req");
            start_item(req);
            req.word_index = i;
            req.instr_word = 32'hDEAD0000 + i;
            finish_item(req);
        end
    endtask
endclass
