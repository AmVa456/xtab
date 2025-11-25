# Makefile for cross-platform development
# 
# Usage:
#   make setup    - Set up development environment
#   make test     - Run tests
#   make lint     - Run linting
#   make build    - Build the project
#   make clean    - Clean build artifacts
#
# Windows (PowerShell) usage:
#   .\scripts\setup-dev.ps1           (setup)
#   npm test                          (test, if Node.js project)
#   npm run lint                      (lint, if Node.js project)
#   npm run build                     (build, if Node.js project)
#
# Note: Windows users without make can use PowerShell scripts directly
# or install make via: winget install GnuWin32.Make

.PHONY: setup test lint build clean help

# Default target
.DEFAULT_GOAL := help

# Detect OS
UNAME_S := $(shell uname -s 2>/dev/null || echo Windows)

# Setup development environment
setup:
ifeq ($(UNAME_S),Windows)
	@echo "On Windows, please run: powershell -ExecutionPolicy Bypass -File scripts/setup-dev.ps1"
else
	@chmod +x scripts/setup-dev.sh
	@./scripts/setup-dev.sh
endif

# Run tests
test:
	@echo "Running tests..."
	@if [ -f "package.json" ]; then \
		npm test --if-present; \
	elif [ -f "requirements.txt" ] || [ -f "pytest.ini" ]; then \
		python -m pytest -v || true; \
	elif ls *.sln 1>/dev/null 2>&1; then \
		dotnet test; \
	else \
		echo "No test framework detected. Skipping tests."; \
	fi

# Run linting
lint:
	@echo "Running linting..."
	@if [ -f "package.json" ]; then \
		npm run lint --if-present; \
	elif [ -f "requirements.txt" ]; then \
		python -m flake8 . --count --select=E9,F63,F7,F82 --show-source --statistics || true; \
	else \
		echo "No lint tool configured. Skipping lint."; \
	fi
	@echo "Linting YAML files..."
	@if command -v yamllint > /dev/null 2>&1; then \
		yamllint -c .yamllint .github/workflows/ || true; \
		yamllint -c .yamllint azure-pipelines.yml || true; \
	else \
		echo "yamllint not installed. Install with: pip install yamllint"; \
	fi

# Build the project
build:
	@echo "Building project..."
	@if [ -f "package.json" ]; then \
		npm run build --if-present; \
	elif ls *.sln 1>/dev/null 2>&1; then \
		dotnet build; \
	else \
		echo "No build system detected. Nothing to build."; \
	fi

# Clean build artifacts
clean:
	@echo "Cleaning build artifacts..."
	@rm -rf node_modules dist build .cache .pytest_cache __pycache__ || true
	@rm -rf bin obj *.egg-info .coverage coverage.xml test-results.xml || true
	@find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	@find . -type f -name "*.pyc" -delete 2>/dev/null || true
	@echo "Clean complete."

# Help target
help:
	@echo "Available targets:"
	@echo "  setup    - Set up development environment"
	@echo "  test     - Run tests"
	@echo "  lint     - Run linting"
	@echo "  build    - Build the project"
	@echo "  clean    - Clean build artifacts"
	@echo ""
	@echo "Windows users without make:"
	@echo "  Run: powershell -ExecutionPolicy Bypass -File scripts/setup-dev.ps1"
	@echo "  Or install make via: winget install GnuWin32.Make"
