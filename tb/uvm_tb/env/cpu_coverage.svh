class cpu_coverage extends uvm_subscriber #(retire_item);
    `uvm_component_utils(cpu_coverage)

    logic [31:0] regs [32];

    op_e op;
    logic [4:0] rd;
    logic [4:0] rs1, rs2;
    bit writes_rd, uses_r1, uses_r2;


    logic [4:0] hist_rd [1:3];
    bit hist_wr [1:3];
    logic [1:0] rs1_dist, rs2_dist;
    bit double_write;
    bit x0_forward;


    
    

    covergroup cg_ops;
        option.per_instance = 1;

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

    covergroup cg_hazard;
        option.per_instance = 1;
        cp_rs1_dist: coverpoint rs1_dist iff (uses_r1) {
            bins none = {0};
            bins d[] = {[1:3]};
        }
        cp_rs2_dist: coverpoint rs2_dist iff (uses_r2) {
            bins none = {0};
            bins d[] = {[1:3]};
        }

        both_dist: cross cp_rs1_dist, cp_rs2_dist;

        cp_read_read: coverpoint double_write {
            bins hit = {1};
        }

        cp_read_write_x0: coverpoint x0_forward {
            bins hit = {1};
        }

    endgroup

    // covergroup cg_operands;
    // endgroup
    
    // covergroup cg_mem;
    // endgroup

    // covergroup cg_branch;
    // endgroup

    // covergroup cg_flush;
    // endgroup

    function new (string name = "cpu_coverage", uvm_component parent = null);
        super.new(name, parent);
        cg_ops = new();
        cg_hazard = new();

    endfunction

    function void write(retire_item t);
        op = decode(t.instr);
        rd = t.instr[11:7];
        rs1 = t.instr[19:15];
        rs2 = t.instr[24:20];
        writes_rd = !(op inside {SB, SH, SW, BEQ, BNE, BLT, BGE, BLTU, BGEU, EBREAK, ILLEGAL});
        uses_r1 = !(op inside {LUI, AUIPC, JAL, EBREAK, ILLEGAL});
        uses_r2 = !(op inside {LUI, AUIPC, JAL, ADDI, XORI, ORI, ANDI, SLLI, SRLI, SRAI, SLTI, SLTIU, EBREAK, LB, LH, LW, LBU, LHU, JALR, ILLEGAL});


        rs1_dist = get_dist(rs1);
        rs2_dist = get_dist(rs2);
        double_write = (get_write_write(rs1) && rs1 != 0 && (uses_r1)) || (get_write_write(rs2) && rs2 != 0 && uses_r2);
        x0_forward = (zero_forward() && ((rs1 == 0 && uses_r1) || (rs2 == 0 && uses_r2)));


        cg_ops.sample();
        cg_hazard.sample();


        hist_rd[3] = hist_rd[2]; hist_wr[3] = hist_wr[2];
        hist_rd[2] = hist_rd[1]; hist_wr[2] = hist_wr[1];
        hist_rd[1] = rd; hist_wr[1] = writes_rd;
    endfunction
        
    
    function logic [1:0] get_dist(logic [4:0] rs);
        if (rs == 0) return 0;
        for (int i = 1; i <= 3; i++)
            if (hist_wr[i] && hist_rd[i] == rs) return i;
        return 0;
    endfunction
    
    function bit get_write_write(logic [4:0] rs);
        for (int i = 1; i <= 2; i++) begin
            for (int j = i + 1; j <= 3; j++) begin
                if(hist_wr[i] && hist_wr[j] && hist_rd[i] == hist_rd[j] && hist_rd[i] == rs) return 1;
            end
        end
        return 0;
    endfunction

    function bit zero_forward();
        for (int i = 1; i <= 3; i++)
            if(hist_wr[i] && hist_rd[i] == 0) return 1;
        return 0;
    endfunction



endclass


