# Makefile for PLIC Chisel Project
# Provides convenient shortcuts for common operations

.PHONY: help compile test clean generate-all generate-cell generate-gateway generate-core verilog-copy

# Default target
help:
	@echo "PLIC Chisel Project - Available Commands"
	@echo "=========================================="
	@echo ""
	@echo "  make compile        - Compile the Chisel project"
	@echo "  make test          - Run all tests"
	@echo "  make test-cell     - Run PlicCell tests only"
	@echo "  make generate-all  - Generate Verilog for all modules"
	@echo "  make generate-cell - Generate Verilog for PlicCell"
	@echo "  make generate-gateway - Generate Verilog for PlicGateway"
	@echo "  make generate-core - Generate Verilog for PlicCore"
	@echo "  make clean         - Clean build artifacts"
	@echo "  make clean-all     - Clean everything including generated files"
	@echo "  make show-verilog  - Show generated Verilog files"
	@echo ""
	@echo "Integration:"
	@echo "  make verilog-copy VERILOG_DEST=<path> - Copy generated Verilog to destination"
	@echo ""
	@echo "Example:"
	@echo "  make verilog-copy VERILOG_DEST=../original-plic-repo/rtl/verilog/"
	@echo ""

# Compile the project
compile:
	@echo "Compiling Chisel project..."
	sbt compile
	@echo "✓ Compilation complete"

# Run all tests
test:
	@echo "Running all tests..."
	sbt test
	@echo "✓ Tests complete"

# Run specific test
test-cell:
	@echo "Running PlicCell tests..."
	sbt "testOnly plic.PlicCellTest"

test-gateway:
	@echo "Running PlicGateway tests..."
	sbt "testOnly plic.PlicGatewayTest"

# Generate all Verilog modules
generate-all:
	@echo "Generating Verilog for all modules..."
	sbt "runMain plic.PlicGeneratorAll"
	@echo "✓ All modules generated"
	@make show-verilog

# Generate individual modules
generate-cell:
	@echo "Generating PlicCell Verilog..."
	sbt "runMain plic.PlicCellGenerator"
	@echo "✓ PlicCell.v generated"

generate-gateway:
	@echo "Generating PlicGateway Verilog..."
	sbt "runMain plic.PlicGatewayGenerator"
	@echo "✓ PlicGateway.v generated"

generate-target:
	@echo "Generating PlicTarget Verilog..."
	sbt "runMain plic.PlicTargetGenerator"
	@echo "✓ PlicTarget.v generated"

generate-core:
	@echo "Generating PlicCore Verilog..."
	sbt "runMain plic.PlicCoreGenerator"
	@echo "✓ PlicCore.v generated"

# Show generated files
show-verilog:
	@echo ""
	@echo "Generated Verilog files:"
	@echo "========================"
	@ls -lh generated/*.v 2>/dev/null || echo "No Verilog files found. Run 'make generate-all' first."
	@echo ""

# Clean targets
clean:
	@echo "Cleaning build artifacts..."
	sbt clean
	@rm -rf test_run_dir
	@echo "✓ Clean complete"

clean-all: clean
	@echo "Cleaning generated files..."
	@rm -rf generated/*.v generated/*.fir generated/*.anno.json
	@echo "✓ All artifacts cleaned"

# Copy Verilog files to destination (for integration)
verilog-copy:
ifndef VERILOG_DEST
	@echo "ERROR: VERILOG_DEST not set"
	@echo "Usage: make verilog-copy VERILOG_DEST=/path/to/destination/"
	@exit 1
endif
	@echo "Copying Verilog files to $(VERILOG_DEST)..."
	@mkdir -p $(VERILOG_DEST)
	@cp generated/*.v $(VERILOG_DEST)
	@echo "✓ Verilog files copied to $(VERILOG_DEST)"
	@ls -lh $(VERILOG_DEST)*.v

# Quick workflow: compile, test, and generate
all: compile test generate-all
	@echo ""
	@echo "✓ Complete workflow finished successfully!"
	@echo "  - Code compiled"
	@echo "  - Tests passed"
	@echo "  - Verilog generated"

# SBT console
console:
	@echo "Opening SBT console..."
	sbt console

# Check SBT installation
check:
	@echo "Checking environment..."
	@echo -n "SBT: "
	@which sbt && sbt --version | head -n 1 || echo "NOT FOUND"
	@echo -n "Java: "
	@java -version 2>&1 | head -n 1 || echo "NOT FOUND"
	@echo -n "Scala: "
	@scala -version 2>&1 || echo "NOT FOUND (not required if using SBT)"
	@echo ""
	@echo "Project structure:"
	@tree -L 3 -I 'target|test_run_dir' . 2>/dev/null || find . -maxdepth 3 -type d | grep -v target | grep -v test_run_dir

# Initialize git (if not already initialized)
git-init:
	@if [ ! -d .git ]; then \
		echo "Initializing git repository..."; \
		git init; \
		git add .; \
		git commit -m "Initial commit: PLIC Chisel implementation"; \
		echo "✓ Git repository initialized"; \
	else \
		echo "Git repository already exists"; \
	fi

# Quick reference
quick:
	@echo "Quick Reference:"
	@echo "================"
	@echo ""
	@echo "First time setup:"
	@echo "  1. make compile"
	@echo "  2. make test"
	@echo "  3. make generate-all"
	@echo ""
	@echo "Development workflow:"
	@echo "  1. Edit source files in src/main/scala/plic/"
	@echo "  2. make compile"
	@echo "  3. make test"
	@echo "  4. make generate-all"
	@echo ""
	@echo "Integration with Verilog repo:"
	@echo "  make verilog-copy VERILOG_DEST=../plic-verilog/rtl/"
	@echo ""