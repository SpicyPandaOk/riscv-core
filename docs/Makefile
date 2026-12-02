SIM_DIR  := sim
FILELIST_TEST := filestest.f
FILELIST_RUN := filesrun.f
FILELIST_UVM := filesuvm.f
ASSEMBLER := ../sw/assembler.py




TEST_PROGRAM := ../sw/testassembly.asm
PROGRAM ?= ../sw/assembly.asm

MACRO ?= 0
SRAM_MODEL ?= ../rtl/sky130_sram_2kbyte_1rw1r_32x512_8.v
GUI ?= 0
PLUSARGS ?= 

XRUN := xrun

XRUN_FLAGS := -sv -timescale 1ns/1ps -access +rwc -licqueue \
				+incdir+../tb +incdir+../rtl +incdir+../tb/uvm_tb

PROG_HEX ?= ../sw/instmemp.hex

ifeq ($(MACRO),1)
 XRUN_FLAGS += +define+USE_SRAM_MACRO
 MODEL_FILES := $(SRAM_MODEL)
else
 MODEL_FILES :=
endif

ifeq ($(GUI),1)
 XRUN_FLAGS += -gui
endif




.PHONY: all assemble-run assemble-test test run uvm wave clean libref

all: run

assemble-run:
	python3 $(ASSEMBLER) $(PROGRAM)


assemble-test:
	python3 $(ASSEMBLER) $(TEST_PROGRAM)


test: assemble-test | $(SIM_DIR)
	$(XRUN) $(XRUN_FLAGS) \
		-xmlibdirname $(SIM_DIR)/xcelium.d.test \
		-l $(SIM_DIR)/test.log \
		$(MODEL_FILES) -f $(FILELIST_TEST) +PROG=$(PROG_HEX) $(PLUSARGS)

run: assemble-run | $(SIM_DIR)
	$(XRUN) $(XRUN_FLAGS) \
		-xmlibdirname $(SIM_DIR)/xcelium.d.run \
		-l $(SIM_DIR)/run.log \
		$(MODEL_FILES) -f $(FILELIST_RUN) +PROG=$(PROG_HEX) $(PLUSARGS)

libref:
	$(MAKE) -C ../sw/simulator libref.so

uvm: assemble-run libref | $(SIM_DIR)
	$(XRUN) $(XRUN_FLAGS) \
		-sv_lib ../sw/simulator/libref \
	    -xmlibdirname $(SIM_DIR)/xcelium.d.uvm \
		-l $(SIM_DIR)/uvm.log \
		$(MODEL_FILES) -f $(FILELIST_UVM) +PROG=$(PROG_HEX) \
		-uvm -uvmhome CDNS-1.2 -top tb_top_uvm +UVM_TESTNAME=cpu_base_test $(PLUSARGS)


wave:
	simvision $(SIM_DIR)/dump.vcd &

$(SIM_DIR):
	mkdir -p $(SIM_DIR)

clean:
	rm -rf $(SIM_DIR) xcelium.d xrun.history xrun.log xrun.key .simvision waves.shm