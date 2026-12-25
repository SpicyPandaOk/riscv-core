class cpu_coverage extends uvm_subscriber #(retire_item);
    `uvm_component_utils(cpu_coverage)

    logic [31:0] regs [32];
    logic [31:0] r1, r2;

    op_e op;
    logic [4:0] rd;
    logic [4:0] rs1, rs2;
    bit writes_rd, uses_r1, uses_r2;


    logic [4:0] hist_rd [1:3];
    bit hist_wr [1:3];
    logic [1:0] rs1_dist, rs2_dist;
    bit double_write;
    bit x0_forward;

    logic [4:0] shamt;

    logic [1:0] div_case;


    
    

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

    covergroup cg_operands;
        option.per_instance = 1;
        cp_shift_op: coverpoint op {
            bins s[] = {SLL, SRL, SRA, SLLI, SRLI, SRAI};
        }
        cp_shamt: coverpoint shamt {
            bins zero = {0};
            bins one = {1};
            bins mid = {[2:30]};
            bins max = {31};
        }
        cp_rs1_sign: coverpoint r1[31] {
            bins pos = {0}; 
            bins neg = {1};
        }
        shift_x: cross cp_shift_op, cp_shamt, cp_rs1_sign;
        cp_rs1_val: coverpoint r1 iff (uses_r1) {
            bins r1_zero = {0};
            bins r1_one = {1};
            bins r1_neg_one = {32'hFFFFFFFF};
            bins r1_high_pos = {32'h7FFFFFFF};
            bins r1_high_neg = {32'h80000000};
            bins r1_mid_pos = {[2:32'h7FFFFFFE]};
            bins r1_mid_neg = {[32'h80000001: 32'hFFFFFFFE]};
        }
        cp_rs2_val: coverpoint r2 iff (uses_r2) {
            bins r2_zero = {0};
            bins r2_one = {1};
            bins r2_neg_one = {32'hFFFFFFFF};
            bins r2_high_pos = {32'h7FFFFFFF};
            bins r2_high_neg = {32'h80000000};
            bins r2_mid_pos = {[2:32'h7FFFFFFE]};
            bins r2_mid_neg = {[32'h80000001: 32'hFFFFFFFE]};
        }

        cp_sign_op: coverpoint op {
            bins m[] = {MUL, MULH, MULHSU, MULHU, SLT, SLTU};
        }
        cp_rs2_sign: coverpoint r2[31] {
            bins pos = {0};
            bins neg = {1};
        }
        sign_x: cross cp_sign_op, cp_rs1_sign, cp_rs2_sign;

        cp_div_op: coverpoint op {
            bins d[] = {DIV, DIVU, REM, REMU};
        }
        cp_div_case: coverpoint div_case {
            bins normal = {0};
            bins div_zero = {1};
            bins overflow = {2};
        }
        div_x: cross cp_div_op, cp_div_case {
                ignore_bins no_ovf = binsof(cp_div_op) intersect {DIVU, REMU} && 
                                     binsof(cp_div_case.overflow);
        }

       
    endgroup
    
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
        cg_operands = new();
        regs = '{default: 0};

    endfunction

    function void write(retire_item t);
        op = decode(t.instr);
        
        rd = t.instr[11:7];
        rs1 = t.instr[19:15];
        rs2 = t.instr[24:20];
        writes_rd = !(op inside {SB, SH, SW, BEQ, BNE, BLT, BGE, BLTU, BGEU, EBREAK, ILLEGAL});
        uses_r1 = !(op inside {LUI, AUIPC, JAL, EBREAK, ILLEGAL});
        uses_r2 = !(op inside {LUI, AUIPC, JAL, ADDI, XORI, ORI, ANDI, SLLI, SRLI, SRAI, SLTI, SLTIU, EBREAK, LB, LH, LW, LBU, LHU, JALR, ILLEGAL});
        r1 = regs[rs1];
        r2 = regs[rs2];
        shamt = uses_r2 ? r2[4:0] : t.instr[24:20];

        rs1_dist = get_dist(rs1);
        rs2_dist = get_dist(rs2);
        double_write = (get_write_write(rs1) && rs1 != 0 && (uses_r1)) || (get_write_write(rs2) && rs2 != 0 && uses_r2);
        x0_forward = (zero_forward() && ((rs1 == 0 && uses_r1) || (rs2 == 0 && uses_r2)));
        div_case = (r2 == 0) ? 1 : ((r2 == 32'h80000000 && r2 == 32'hFFFFFFFF) ? 2: 0);

        cg_ops.sample();
        cg_hazard.sample();
        cg_operands.sample();


        hist_rd[3] = hist_rd[2]; hist_wr[3] = hist_wr[2];
        hist_rd[2] = hist_rd[1]; hist_wr[2] = hist_wr[1];
        hist_rd[1] = rd; hist_wr[1] = writes_rd;
        if (t.reg_write && t.rd != 0) regs[t.rd] = t.reg_data;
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


