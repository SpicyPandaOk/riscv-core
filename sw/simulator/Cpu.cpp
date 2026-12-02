#include <cstdint>
#include <vector>
#include "InstDecoder.hpp"
#include "Control.hpp"
#include "AluControl.hpp"
#include "Alu.hpp"
#include "Memory.hpp"
#include <iostream>



struct retire_item {
    uint32_t pc;
    uint32_t instr;
    bool reg_write;
    uint32_t rd;
    int32_t reg_data;
    bool st_en;
    uint32_t st_addr;
    uint32_t st_data;
    uint32_t st_be;
    bool halt;
};

retire_item step(CpuState& state)
{
    retire_item ri{};
    ri.pc = state.pc;
    uint32_t instr = state.imem[state.pc >> 2];
    DecodedInstr d  = decode(instr);
    ControlSignal cs = runControl(d);
    AluType sel = runAluControl(d, instr);


    int32_t r1 = static_cast<int32_t>(state.regs[d.rs1]);
    int32_t r2 = static_cast<int32_t>(state.regs[d.rs2]);
    
    int32_t aluA = r1;
    if (d.opcode == 0b0010111) aluA = static_cast<int32_t>(state.pc);
    else if (d.opcode == 0b0110111) aluA = 0;

    AluOut ao = runAlu(sel, aluA, (cs.aluSrc) ? d.imm : r2 );
    int32_t memRes = readMem(state, cs, d, ao.result);
    int32_t regData = ao.result;
    if(cs.memToReg){
        regData = memRes; 
    }
    else if(cs.jump || cs.jalr){
        regData = state.pc + 4;
    }

    ri.instr = instr;
    ri.reg_write = cs.regWrite;
    ri.rd = d.rd;
    ri.reg_data = regData;
    ri.st_en = cs.dataWrite;
    ri.st_addr = ao.result;
    ri.halt = cs.halt;
    int ex_off = (ao.result & 0x3);
    if(cs.dataWrite){
        if (d.funct3 == 0) {
            ri.st_be = 0b0001 << ex_off;
            ri.st_data = static_cast<uint32_t>((r2 & 0xff)) * 0x01010101;
        } else if(d.funct3 == 1) {
            ri.st_be = 0b0011 << ex_off;
            ri.st_data = static_cast<uint32_t>((r2 & 0xffff)) * 0x00010001;
        } else {
            ri.st_be = 0b1111;
            ri.st_data = r2;
        }
    }
    

    ;
    if (cs.dataWrite) writeMem(state, ri.st_addr, ri.st_be, ri.st_data);
    bool bt = decBranch(cs, d, r1, r2);
    int32_t branchTarget = calcBtarget(state, cs, r1, d);
    
    writeReg(state,cs, d, regData);
    updatePc(state, branchTarget, bt);
    if (cs.halt) {
        state.halted = 1;
    }
    
    

    return ri;
}
