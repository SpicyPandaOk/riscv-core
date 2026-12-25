package cpu_uvm_pkg;
    import uvm_pkg::*;

    import "DPI-C" function int ref_init(input string hex_path);
    import "DPI-C" function void ref_step(output int unsigned pc, output int unsigned instr,
                                          output int reg_write, output int unsigned rd, 
                                          output int reg_data, output int st_en,
                                          output int unsigned st_addr, output int unsigned st_data,
                                          output int unsigned st_be, output int halt);
    import "DPI-C" function int ref_check_mem(input int addr);
    import "DPI-C" function void ref_reset();
    import "DPI-C" function void ref_load_word(input int word_addr, input  int unsigned word_data);

    
    `include "env/riscv_isa.svh"
    `include "uvm_macros.svh"
    `include "agents/retire/retire_item.svh"
    `include "env/riscv_ref_model.svh"
    `include "agents/retire/retire_monitor.svh"
    `include "agents/retire/retire_agent.svh"
    `include "agents/loader/loader_item.svh"
    `include "agents/loader/loader_monitor.svh"
    `include "agents/loader/loader_driver.svh"
    `include "agents/loader/loader_agent.svh"
    `include "agents/loader/loader_smoke_seq.svh"
    `include "agents/loader/loader_file_seq.svh"
    `uvm_analysis_imp_decl(_loader)
    `include "env/cpu_coverage.svh"
    `include "sequences/cpu_instr_item.svh"
    `include "sequences/rand_program_seq.svh"
    `include "env/cpu_scoreboard.svh"
    `include "env/cpu_env.svh"
    `include "tests/cpu_base_test.svh"
    `include "tests/loader_smoke_test.svh"
    `include "tests/loader_file_test.svh"
    `include "tests/rand_test.svh"


endpackage