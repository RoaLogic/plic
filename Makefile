GEN_SCRIPT:=scripts/gen_and_sync_verilog.sh

.PHONY: gen-verilog
gen-verilog:
	@bash $(GEN_SCRIPT)
