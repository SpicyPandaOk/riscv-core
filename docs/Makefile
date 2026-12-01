SIM_DIR  := sim
FILELIST_TEST := filestest.f
FILELIST_RUN := filesrun.f
ASSEMBLER := ../sw/assembler.py




TEST_PROGRAM := ../sw/testassembly.asm
PROGRAM ?= sw/assembly.asm

MACRO ?= 0
SRAM_MODEL ?= ../rtl/sky130_sram_2kbyte_1rw1r_32x512_8.v
GUI ?= 0
PLUSARGS ?= 

XRUN := xrun

XRUN_FLAGS := -sv -timescale 1ns/1ps -access +rwc -licqueue \
				+incdir+../tb +incdir+../rtl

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




.PHONY: all assemble-run assemble-test test run wave clean

all: run

assemble-run:
	python3 $(ASSEMBLER) $(PROGRAM)


assemble-test:
	python3 $(ASSEMBLER) $(TEST_PROGRAM)


test: assemnble-test | $(SIM_DIR)
	$(XRUN) $(XRUN_FLAGS) \
		-xmlibdirname $(SIM_DIR)/xcleium.d.test \
		-l $(SIM_DIR)/test.log \
		$(MODEL_FILES) -f $(FILELIST_TEST) +PROG=$(PROG_HEX) $(PLUSARGS)

run: assemble-run | $(SIM_DIR)
	$(XRUN) $(XRUN_FLAGS) \
		-xmlibdirname $(SIM_DIR)/xcelium.d.run \
		-l $(SIM_DIR)/run.log \
		$(MODEL_FILES) -f $(FILELIST_RUN) +PROG=$(PROG_HEX) $(PLUSARGS)

wave:
	simvision $(SIM_DIR)/dump.vcd &

$(SIM_DIR):
	mkdir -p $(SIM_DIR)

clean:
	rm -rf $(SIM_DIR) xcelium.d xrun.history xrun.log xrun.key .simvision waves.shm