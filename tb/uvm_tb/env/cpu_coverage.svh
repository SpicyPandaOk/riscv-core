class cpu_coverage extends uvm_subscriber #(retire_item);
    `uvm_component_utils(cpu_coverage)

    logic [4:0] rd;
    logic [4:0] rs1, rs2;
    bit writes_rd, uses_r1, uses_r2;
    op_e op;

    covergroup cg_ops;

        cp_op: coverpoint op {
            bins R_type[] = {ADD, SUB, XOR, OR, AND, SLL, SRL, SRA, SLT, SLTU};
            bins I_Type[] = {ADDI, XORI, ORI, ANDI, SLLI, SRLI, SRAI, SLTI, SLTIU};
            bins load[] = {LB, LH, LW, LBU, LHU};
            bins store[] = {SB, SH, SW};
            bins branch[] = {BEQ, BNE, BLT, BGE, BLTU, BGEU};
            bins jump[] = {JALR, JAL};
            bins upper[] = {AUIPC, LUI};
            bins system[] = {EBREAK};
            bins mext[] = {MUL, MULH, MULHSU, MULHU, DIV, DIVU, REM, REMU};
        }
        cp_rd: coverpoint rd iff (writes_rd) {
            bins x0 = {0};
            bins regs[] = {[1:31]};
        }
        cp_rs1: coverpoint rs1 iff (uses_r1) {
            bins x0 = {0};
            bins regs[] = {[1:31]};
        }
        cp_rs2: coverpoint rs2 iff (uses_r2) {
            bins x0 = {0};
            bins regs[] = {[1:31]};
        }

    endgroup

    function new (string name = "cpu_coverage", uvm_component parent = null);
        super.new(name, parent);
        cg_ops = new();
    endfunction

    function void write(retire_item t);
        op = decode(t.instr);
        rd = t.instr[11:7];
        rs1 = t.instr[19:15];
        rs2 = t.instr[24:20];
        writes_rd = !(op inside {SB, SH, SW, BEQ, BNE, BLT, BGE, BLTU, BGEU, EBREAK, ILLEGAL});
        uses_r1 = !(op inside {LUI, AUIPC, JAL, EBREAK});
        uses_r2 = !(op inside {LUI, AUIPC, JAL, ADDI, XORI, ORI, ANDI, SLLI, SRLI, SRAI, SLTI, SLTIU, EBREAK, LB, LH, LW, LBU, LHU, JALR});
        cg_ops.sample();

    endfunction
        


endclass


