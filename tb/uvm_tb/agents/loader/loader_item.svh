class loader_item extends uvm_sequence_item;
    `uvm_object_utils(loader_item)

    int word_index;
    logic [31:0] instr_word;

    function new(string name="loader_item");
        super.new(name);
    endfunction


    function string convert2string();
        return $sformatf("index=%0d instr=%08h", word_index, instr_word);
    endfunction

endclass

