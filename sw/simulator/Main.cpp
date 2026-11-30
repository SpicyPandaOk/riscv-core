#include <cstdint>
#include <vector>
#include "InstDecoder.hpp"
#include "Control.hpp"
#include "AluControl.hpp"
#include "Alu.hpp"
#include "Memory.hpp"
#include <iostream>
#include "Cpu.hpp"
#include <string>


int main() {
    CpuState state;
    std::string outline = "";


    std::string address = "sw/instmemp.hex";
    readHexFile(address, state);
    while(!state.halted){
        step(state);
    }

    for(int i = 0; i < 32; i++){
        outline += "x" + std::to_string(i) + " = " + std::to_string(static_cast<int32_t>(state.regs[i])) + "\n";
    }
    for(int i = 0; i < 16; i++){
        outline += "mem[" + std::to_string(i) + "] = " + std::to_string(static_cast<int32_t>(state.dmem[i])) + "\n";
    }

    std::cout << outline;



}