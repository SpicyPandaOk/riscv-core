#include <cstdint>
#include <vector>
#include "InstDecoder.hpp"
#include "Control.hpp"
#include "AluControl.hpp"
#include "Alu.hpp"
#include "Memory.hpp"
#include <iostream>

void step(CpuState& state)
{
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
    writeMem(state, cs, d, r2, ao.result);
    bool bt = decBranch(cs, d, r1, r2);
    int32_t branchTarget = calcBtarget(state, cs, r1, d);
    int32_t regData = ao.result;
    if(cs.memToReg){
        regData = memRes; 
    }
    else if(cs.jump || cs.jalr){
        regData = state.pc + 4;
    }
    writeReg(state,cs, d, regData);
    updatePc(state, branchTarget, bt);
    if (cs.halt) {
        state.halted = 1;
    }
}
