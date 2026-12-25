SIM_DIR  := sim
FILELIST_TEST := filestest.f
FILELIST_RUN := filesrun.f
FILELIST_UVM := filesuvm.f
ASSEMBLER := ../sw/assembler.py

UVM_LOG ?= $(SIM_DIR)/uvm.log
UVM_TEST ?= cpu_base_test

TEST_PROGRAM := ../sw/testassembly.asm
PROGRAM ?= ../sw/assembly.asm

MACRO ?= 0
SRAM_MODEL ?= ../rtl/sky130_sram_2kbyte_1rw1r_32x512_8.v
GUI ?= 0
PLUSARGS ?= 

COV ?= 0
SEED ?= 1
COV_TEST ?= $(UVM_TEST)_s$(SEED)



XRUN := xrun

XRUN_FLAGS := -sv -timescale 1ns/1ps -access +rwc -licqueue \
				+incdir+../tb +incdir+../rtl +incdir+../tb/uvm_tb

PROG_HEX ?= ../sw/instmemp.hex

HEX_ARG ?= +PROG=$(PROG_HEX)

IMC ?= /tools/software/cadence/vmanager/latest/bin/imc


ifeq ($(MACRO),1)
 XRUN_FLAGS += +define+USE_SRAM_MACRO
 MODEL_FILES := $(SRAM_MODEL)
else
 MODEL_FILES :=
endif

ifeq ($(GUI),1)
 XRUN_FLAGS += -gui
endif

ifeq ($(COV),1)
 COV_FLAGS := -coverage functional -covoverwrite \
		      -covworkdir $(SIM_DIR)/cov_work -covtest $(COV_TEST)
else
 COV_FLAGS :=
endif

PROGRAMS = assembly.asm fibonacci_recursive.asm fibonacci.asm othertest.asm sub_word.asm sum_to_recursive.asm sum_to.asm testassembly.asm
GEN_TESTS := ../sw/testasm.py



.PHONY: all assemble-run assemble-test test run uvm wave clean libref regress testplan cov cov-merge

all: run

testplan:
	python3 $(GEN_TESTS)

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


regress: testplan | $(SIM_DIR)
	@pass=0; fail=0; \
	for f in ../sw/tests/*.asm $(addprefix ../sw/,$(PROGRAMS)); do \
		t=$$(basename $$f .asm); \
		log=$(SIM_DIR)/uvm_$$t.log; \
		rm -f $$log; \
		$(MAKE) --no-print-directory uvm PROGRAM=$$f UVM_LOG=$$log > /dev/null 2>&1; \
		if [ ! -f $$log ]; then \
			echo "FAIL $$t (did not run: assembler or build errors)"; fail=$$((fail+1)); \
		elif grep -qs '^UVM_ERROR : *0$$' $$log && grep -qs '^UVM_FATAL : *0$$' $$log; then \
			echo "PASS $$t"; pass=$$((pass+1)); \
		else \
			echo "FAIL $$t  (see $$log)"; fail=$$((fail+1)); \
		fi; \
	done; \
	echo "$$pass passed, $$fail failed"; \
	test $$fail -eq 0


uvm: assemble-run libref | $(SIM_DIR)
	$(XRUN) $(XRUN_FLAGS) \
		-sv_lib ../sw/simulator/libref \
	    -xmlibdirname $(SIM_DIR)/xcelium.d.uvm \
		-l $(UVM_LOG) \
		$(MODEL_FILES) -f $(FILELIST_UVM) $(HEX_ARG) \
		-uvm -uvmhome CDNS-1.2 -top tb_top_uvm +UVM_TESTNAME=$(UVM_TEST) \
		-svseed $(SEED) $(COV_FLAGS) $(PLUSARGS)
cov:
	$(IMC) -load $(SIM_DIR)/cov_work/scope/$(COV_TEST) &
cov-merge:
	$(IMC) -execcmd "merge $(SIM_DIR)/cov_work/scope/rand_test_s* -overwrite -out rand_all"
wave:
	simvision $(SIM_DIR)/dump.vcd &

$(SIM_DIR):
	mkdir -p $(SIM_DIR)

clean:
	rm -rf $(SIM_DIR) xcelium.d xrun.history xrun.log xrun.key .simvision waves.shm