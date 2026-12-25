typedef enum {ADD, SUB, XOR, OR, AND, SLL, SRL, SRA, SLT, SLTU,
                  MUL, MULH, MULHSU, MULHU, DIV, DIVU, REM, REMU,ADDI,
                  XORI, ORI, ANDI, SLLI, SRLI, SRAI, SLTI, SLTIU,LB, LH,
                  LW, LBU, LHU, SB, SH, SW, BEQ, BNE, BLT, BGE,BLTU, BGEU,
                  JAL, JALR, LUI, AUIPC, EBREAK, ILLEGAL} op_e;

function automatic op_e decode(logic [31:0] instr);
        op_e op;
        op = ILLEGAL;
        case(instr[6:0])
            7'b0110011: begin
                case(instr[14:12])
                    3'h0: begin
                        case(instr[31:25])
                            7'h00: op = ADD;
                            7'h01: op = MUL;
                            7'h20: op = SUB;
                            default: op = ILLEGAL;
                        endcase
                    end
                    3'h1: op = (instr[31:25] == 7'h00) ? SLL : MULH;
                    3'h2: op = (instr[31:25] == 7'h00) ? SLT : MULHSU;
                    3'h3: op = (instr[31:25] == 7'h00) ? SLTU : MULHU;
                    3'h4: op = (instr[31:25] == 7'h00) ? XOR : DIV;
                    3'h5: begin
                        case(instr[31:25])
                            7'h00: op = SRL;
                            7'h01: op = DIVU;
                            7'h20: op = SRA;
                            default: op = ILLEGAL;
                        endcase
                    end

                    3'h6: op = (instr[31:25] == 7'h00) ? OR : REM;
                    3'h7: op = (instr[31:25] == 7'h00) ? AND : REMU;
                    default: op = ILLEGAL;
                endcase
            end
            7'b0010011: begin
                case(instr[14:12])
                    3'h0: op = ADDI;
                    3'h1: op = SLLI;
                    3'h2: op = SLTI;
                    3'h3: op = SLTIU;
                    3'h4: op = XORI;
                    3'h5: op = (instr[31:25] == 7'h00) ? SRLI : SRAI;
                    3'h6: op = ORI;
                    3'h7: op = ANDI;
                    default: op = ILLEGAL;
                endcase
            end
            7'b0000011: begin
                case(instr[14:12])
                    3'h0: op = LB;
                    3'h1: op = LH;
                    3'h2: op = LW;
                    3'h4: op = LBU;
                    3'h5: op = LHU;
                    default: op = ILLEGAL;
                endcase
            end
            7'b0100011: begin
                case(instr[14:12])
                    3'h0: op = SB;
                    3'h1: op = SH;
                    3'h2: op = SW;
                    default: op = ILLEGAL;
                endcase
            end
            7'b1100011: begin
                case(instr[14:12])
                    3'h0: op = BEQ;
                    3'h1: op = BNE;
                    3'h4: op = BLT;
                    3'h5: op = BGE;
                    3'h6: op = BLTU;
                    3'h7: op = BGEU;
                    default: op = ILLEGAL;
                endcase
            end

            7'b1101111: op = JAL;
            7'b1100111: op = JALR;
            7'b0110111: op = LUI;
            7'b0010111: op = AUIPC;
            7'b1110011: op = EBREAK;
        endcase
        return op;
    endfunction
