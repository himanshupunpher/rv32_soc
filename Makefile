# ============================================================
# RV32 SoC Project
# Simulation: ModelSim Intel FPGA Edition
# ============================================================

PROJECT := rv32_soc

MODELSIM_ROOT := /opt/intelFPGA_lite/20.1/modelsim_ase
VLOG := $(MODELSIM_ROOT)/bin/vlog
VSIM := $(MODELSIM_ROOT)/bin/vsim
VLIB := $(MODELSIM_ROOT)/bin/vlib
VMAP := $(MODELSIM_ROOT)/bin/vmap

BUILD_DIR := build/sim
WORK_DIR := $(BUILD_DIR)/work

RTL_FILELIST := sim/filelists/rtl.f
TB_FILELIST := sim/filelists/tb.f

TOP := tb_mux2

.PHONY: all sim compile run wave clean help

all: sim

help:
	@echo "RV32 SoC simulation targets"
	@echo "  make compile  - Compile RTL and testbench"
	@echo "  make run     - Run simulation"
	@echo "  make sim     - Compile and run simulation"
	@echo "  make wave    - Open waveform viewer"
	@echo "  make clean   - Remove generated simulation files"

compile:
	mkdir -p $(BUILD_DIR)
	cd $(BUILD_DIR) && $(VLIB) work
	cd $(BUILD_DIR) && $(VMAP) work work
	cd $(BUILD_DIR) && $(VLOG) -work work -f ../../$(TB_FILELIST)

run:
	cd $(BUILD_DIR) && $(VSIM) -c -do "run -all; quit" work.$(TOP)

sim: compile run

wave:
	$(VSIM) -view $(BUILD_DIR)/tb_mux2.vcd

clean:
	rm -rf $(BUILD_DIR)
