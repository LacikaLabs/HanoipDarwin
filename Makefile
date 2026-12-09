.PHONY: help check-host status

help:
	@echo "HanoipDarwin development targets:"
	@echo "  make check-host  Check for basic host development tools"
	@echo "  make status      Print the current project target and bring-up status"

check-host:
	@bash scripts/check-host.sh

status:
	@echo "Project: HanoipDarwin"
	@echo "Target: Motorola Moto G60 (hanoip), ARM64"
	@echo "Kernel: Apple XNU"
	@echo "State: early bring-up; physical-device boot not yet achieved"
