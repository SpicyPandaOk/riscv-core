#include "Cpu.hpp"

static CpuState state;

extern "C" {
    bool ref_init(const char* addr) {
        state = CpuState{};

        return (readHexFile(addr, state) ? 1 : 0) ;

    }
    void ref_step(unsigned int* pc, unsigned int* instr,
                  int* reg_write, unsigned int* rd,
                  int* reg_data, int* st_en, 
                  unsigned int* st_addr, unsigned int* st_data,
                  unsigned int* st_be, int* halt) {
        retire_item ri = step(state);
        *pc = ri.pc;
        *instr = ri.instr;
        *reg_write = (ri.reg_write ? 1 : 0);
        *rd = ri.rd;
        *reg_data = ri.reg_data;
        *st_en = (ri.st_en ? 1 : 0);
        *st_addr = ri.st_addr;
        *st_data = ri.st_data;
        *st_be = ri.st_be;
        *halt = (ri.halt ? 1 : 0);
    }
    int ref_check_mem(int addr) {
        return state.dmem[addr & 0x1ff];
    }
    bool reset() {
        state = CpuState{};
    }
    void load_word(int word_index, unsigned int instr_word) {
        int be = 0b1111;
        state.imem[index & 0x1FF] = word;
    }
    
}