interface dmem_backdoor_if ();

    function logic[31:0] grab_mem(int index);
        return dut.dmem.peek(index);
    endfunction
endinterface
