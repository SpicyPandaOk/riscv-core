class cpu_instr_item extends uvm_sequence_item;
    `uvm_object_utils(cpu_instr_item)
    typedef enum {ADD, SUB, XOR, OR, AND, SLL, SRL, SRA, SLT, SLTU,
                  MUL, MULH, MULHSU, MULHU, DIV, DIVU, REM, REMU,ADDI,
                  XORI, ORI, ANDI, SLLI, SRLI, SRAI, SLTI, SLTIU,LB, LH,
                  LW, LBU, LHU, SB, SH, SW, BEQ, BNE, BLT, BGE,BLTU, BGEU,
                  JAL, JALR, LUI, AUIPC} op_e;

    function new(string name = "cpu_instr_item");
        super.new(name);
    endfunction
    
    

    rand logic [4:0] rs2;
    rand logic [4:0] rs1;
    rand logic [4:0] rd;
    rand op_e op;
    rand int imm;
    // rand bit same_reg;

    // int idx;
    // int prog_len;

    constraint c_opcode {
        op inside {ADD, SUB, XOR, OR, AND, SLL, SRL, SRA, SLT, SLTU,
                  ADDI, XORI, ORI, ANDI, SLLI, SRLI, SRAI, SLTI, SLTIU,
                  MUL, MULH, MULHSU, MULHU, DIV, DIVU, REM, REMU};
    }


    constraint c_reg_bias {
        rd dist {0 :/ 5, [1:7] :/ 70, [8:31] :/ 25};
        rs1 dist {0 :/ 5, [1:7] :/ 70, [8:31] :/ 25};
        rs2 dist {0 :/ 5, [1:7] :/ 70, [8:31] :/25};
    }

    constraint c_imm_range {
        imm dist { 0 :/ 5, 1 :/ 5, -1 :/ 5, 2047 :/ 5, -2048 :/ 5, [-2048:2047] :/ 75};
        (op == SLLI || op == SRLI || op == SRAI) -> imm inside {[0:31]};
    }

    function bit is_r_type(op_e o);
        return o inside {[ADD:REMU]};
    endfunction 

    function logic[31:0] encode();
        logic [31:0] word;
        logic [11:0] i_imm;
        
        logic [6:0] f7 = '0;
        logic [2:0] f3 = '0;

        i_imm = imm[11:0];
        word = '0;

        if (is_r_type(op)) begin
            case (op)
                ADD: {f7, f3} = {7'h00, 3'h0};
                SUB: {f7, f3} = {7'h20, 3'h0};
                XOR: {f7, f3} = {7'h00, 3'h4};
                OR: {f7, f3} = {7'h00, 3'h6};
                AND: {f7, f3} = {7'h00, 3'h7};
                SLL: {f7, f3} = {7'h00, 3'h1};
                SRL: {f7, f3} = {7'h00, 3'h5};
                SRA: {f7, f3} = {7'h20, 3'h5};
                SLT: {f7, f3} = {7'h00, 3'h2};
                SLTU: {f7, f3} = {7'h00, 3'h3};
                MUL: {f7, f3} = {7'h01, 3'h0};
                MULH: {f7, f3} = {7'h01, 3'h1};
                MULHSU: {f7, f3} = {7'h01, 3'h2};
                MULHU: {f7, f3} = {7'h01, 3'h3};
                DIV: {f7, f3} = {7'h01, 3'h4};
                DIVU: {f7, f3} = {7'h01, 3'h5};
                REM: {f7, f3} = {7'h01, 3'h6};
                REMU: {f7, f3} = {7'h01, 3'h7};
                default: `uvm_fatal("MISSING_OP", $sformatf("%s was not encoded", op.name().tolower()))
            endcase
            word = {f7, rs2, rs1, f3, rd, 7'b0110011};
        end else begin
            case (op)
                ADDI: f3 = 3'h0;
                XORI: f3 = 3'h4;
                ORI: f3 = 3'h6;
                ANDI: f3 = 3'h7;
                SLLI: {f3, i_imm[11:5]} = {3'h1, 7'h00};
                SRLI: {f3, i_imm[11:5]} = {3'h5, 7'h00};
                SRAI: {f3, i_imm[11:5]} = {3'h5, 7'h20};
                SLTI: f3 = 3'h2;
                SLTIU: f3 = 3'h3;
                default: `uvm_fatal("MISSING_OP", $sformatf("%s was not encoded", op.name().tolower()))

            endcase
            word = {i_imm[11:0], rs1, f3, rd, 7'b0010011};
        end
        return word;

    endfunction

    function string asm();
        if (is_r_type(op)) begin
            return $sformatf("%s x%0d, x%0d, x%0d", op.name().tolower(), rd, rs1, rs2);
        end else begin
            return $sformatf("%s x%0d, x%0d, %0d", op.name().tolower(), rd, rs1, imm);
        end
    endfunction




endclass


