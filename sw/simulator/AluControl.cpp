#include "InstDecoder.hpp"
#include <cstdint>

enum class AluType : uint8_t{
    ALU_add, ALU_sub, ALU_xor, ALU_or, ALU_and, ALU_sll, ALU_srl, ALU_sra, ALU_slt, ALU_sltu,
    ALU_mul, ALU_mulh, ALU_mulsu, ALU_mulu, ALU_div, ALU_divu, ALU_rem, ALU_remu, Invalid
};

AluType runAluControl(DecodedInstr d, uint32_t instr)
{
    AluType sel = AluType::Invalid;
    switch(d.opcode)
    {
        case 0b0110011:
        {
            switch(d.funct3)
            {
                case 0x0:
                {
                    if(d.funct7 == 0x00){
                        sel = AluType::ALU_add;
                    }
                    else if (d.funct7 == 0x01) {
                        sel = AluType::ALU_mul;
                    }
                    else{
                        sel = AluType::ALU_sub;
                    }
                    break;
                }
                case 0x1:{
                    if (d.funct7 == 0x01) {
                        sel = AluType::ALU_mulh;
                    } 
                    else {
                        sel = AluType::ALU_sll;
                    }
                    break;
                }
                case 0x2:
                {
                    if (d.funct7 == 0x01) {
                        sel = AluType::ALU_mulsu;
                    } else {
                       sel = AluType::ALU_slt;
                    }
                    break;
                }
                case 0x3:
                {
                    if (d.funct7 == 0x01) {
                        sel = AluType::ALU_mulu;
                    } else {
                        sel = AluType::ALU_sltu;
                    }
                    break;
                }
                case 0x4:{
                    if (d.funct7 == 0x01) {
                        sel = AluType::ALU_div;
                    } else {
                        sel = AluType::ALU_xor;
                    }
                    break;
                }
                case 0x5:
                {
                    if(d.funct7 == 0x00){
                        sel = AluType::ALU_srl;
                    } else if (d.funct7 == 0x01) {
                        sel = AluType::ALU_divu;
                    }
                    else{
                        sel = AluType::ALU_sra;
                    }
                    break;
                }
                case 0x6:{
                    if (d.funct7 == 0x01) {
                        sel = AluType::ALU_rem;
                    } else {
                        sel = AluType::ALU_or;
                    }
                    break;
                }
                case 0x7:{
                    if (d.funct7 == 0x01) {
                        sel = AluType::ALU_remu;
                    } else {
                        sel = AluType::ALU_and;
                    }                    
                    break;
                }
                
            }
            break;
        }
        case 0b0010011:
        {
            switch(d.funct3)
            {
                case 0x0:{
                    sel = AluType::ALU_add;
                    break;
                }
                case 0x4:{
                    sel = AluType::ALU_xor;
                    break;
                }
                case 0x6:{
                    sel = AluType::ALU_or;
                    break;
                }
                case 0x7:{
                    sel = AluType::ALU_and;
                    break;
                }
                case 0x1:{
                    sel = AluType::ALU_sll;
                    break;

                }
                case 0x5:{
                    if(((instr >> 25) & 0x7f) == 0x00){
                        sel = AluType::ALU_srl;
                    }
                    else{
                        sel = AluType::ALU_sra;
                    }
                    break;
                }
                case 0x2:{
                    sel = AluType::ALU_slt;
                    break;
                }
                case 0x3:{
                    sel = AluType::ALU_sltu;
                    break;
                }
                
            }
            break;
        }
        case 0b0000011:
        {
            sel = AluType::ALU_add;
            break;
        }
        case 0b0100011:
        {
            sel = AluType::ALU_add;
            break;
        }
        case 0b1100011:{
            sel = AluType::ALU_sub;
            break;
        }
        case 0b1101111:{
            sel = AluType::ALU_add;
            break;
        }
        case 0b1100111:
        {
            sel = AluType::ALU_add;
            break;
        }
        case 0b0110111:{
            sel = AluType::ALU_add;
            break;
        }
        case 0b0010111:{
            sel = AluType::ALU_add;
            break;
        }
    }
    return sel;
}