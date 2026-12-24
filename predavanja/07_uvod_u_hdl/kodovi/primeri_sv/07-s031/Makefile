.DEFAULT_GOAL := run_verilator
PYTHON ?= python3
LECTURE := 07_uvod_u_hdl
SLIDE := 07-s031
TOP ?= tb_mux_2_1
HDL_LOCAL ?= 0
RUNNER := ../../../../_alati/simulacija_sv.py
WAVES := ../../../build/redizajn/systemverilog/$(SLIDE)
.PHONY: run_verilator run_iverilog run_student view_wave
run_verilator:
	$(PYTHON) $(RUNNER) --lecture "$(LECTURE)" --slide "$(SLIDE)" --engine verilator --top "$(TOP)" $(if $(filter 1,$(HDL_LOCAL)),--local,)
run_iverilog:
	$(PYTHON) $(RUNNER) --lecture "$(LECTURE)" --slide "$(SLIDE)" --engine iverilog --top "$(TOP)" $(if $(filter 1,$(HDL_LOCAL)),--local,)
run_student: TOP := tb_mux_2_1_bez_provere
run_student: run_verilator
view_wave:
	gtkwave "$(WAVES)/verilator/$(TOP)/$(TOP).vcd"
