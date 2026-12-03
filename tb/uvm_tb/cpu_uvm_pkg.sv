package cpu_uvm_pkg;
    import uvm_pkg::*;

    import "DPI-C" function int ref_init(input string hex_path);
    import "DPI-C" function void ref_step(output int unsigned pc, output int unsigned instr,
                                          output int reg_write, output int unsigned rd, 
                                          output int reg_data, output int st_en,
                                          output int unsigned st_addr, output int unsigned st_data,
                                          output int unsigned st_be, output int halt);
    import "DPI-C" function int ref_check_mem(input int addr);

    `include "uvm_macros.svh"
    `include "retire_item.svh"
    `include "riscv_ref_model.svh"
    `include "retire_monitor.svh"
    `include "retire_agent.svh"
    `include "loader_item"
    `include "loader_monitor"
    `include "loader_agent"
    `include "loader_driver"
    `include "cpu_scoreboard.svh"
    `include "cpu_env.svh"
    `include "cpu_base_test.svh"
endpackage