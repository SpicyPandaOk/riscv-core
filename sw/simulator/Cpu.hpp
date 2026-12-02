#pragma once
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

retire_item step(CpuState& state);