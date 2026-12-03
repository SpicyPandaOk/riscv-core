

module prog_runner ();

reg clk;
reg rst;
reg halted;

always #5 clk <= ~clk;

chip_top dut (
    .clk_i(clk),
    .rst_i(rst),
    .cpu_halted_o(halted),
    .imem_ld_we(1'b0),
    .imem_ld_addr('0),
    .imem_ld_wdata('0)
);


always_ff @(posedge clk) begin
    if (!rst && dut.cpu_i.MEM_WB_valid) begin
        $display("TRACE pc=%08h instr=%08h %s",
            dut.cpu_i.MEM_WB_pc,
            dut.cpu_i.MEM_WB_instr,
            (dut.cpu_i.MEM_WB_reg_write && dut.cpu_i.MEM_WB_rd != 0) ? 
            $sformatf("x%0d <= %0d", dut.cpu_i.MEM_WB_rd, $signed(dut.cpu_i.wb_data))
            : "");
    end
end


task startup;
    rst = 1;
    clk = 0;
    repeat(5) @(posedge clk);
    @(negedge clk) rst = 0;
endtask

task run_prog;
    while(!halted) begin
        @(posedge clk);
    end
endtask

integer i;

initial begin
    startup();
    run_prog();

    $display("-----FINAL REGS-----");
    for (i = 0; i < 32; i++) begin
        $display("x%0d = %0d", i, $signed(dut.cpu_i.my_regs.registers[i]));
    end

    $display("-----FINAL DATA MEM-----");
    for (i = 0; i < 16; i++) begin
        $display("mem[%0d] = %0d", i, $signed(dut.dmem.peek(i)));
    end
    $finish;
end

endmodule
