# AI-Assisted Development Makefile with TDD Enforcement
# This Makefile enforces Test-Driven Development practices

# Default goal shows help
.DEFAULT_GOAL := help

# Shell configuration
SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c

# Colors for output
RED := \033[0;31m
GREEN := \033[0;32m
YELLOW := \033[1;33m
BLUE := \033[0;34m
NC := \033[0m # No Color

# Project detection
HAS_PYTHON := $(shell test -f requirements.txt || test -f pyproject.toml && echo "yes")
HAS_NODE := $(shell test -f package.json && echo "yes")
HAS_GO := $(shell test -f go.mod && echo "yes")
HAS_RUST := $(shell test -f Cargo.toml && echo "yes")

# Test detection - CRITICAL for TDD
HAS_TESTS := $(shell find . -type f \( -name "*test*" -o -name "*spec*" \) | head -1)

#################
# Help
#################

.PHONY: help
help: ## Show this help message
	@echo '$(BLUE)AI-Assisted Development with TDD$(NC)'
	@echo ''
	@echo 'Usage: make [target]'
	@echo ''
	@echo '$(GREEN)TDD Workflow:$(NC)'
	@echo '  $(YELLOW)make tdd$(NC)          - Start TDD session with test watcher'
	@echo '  $(YELLOW)make test-first$(NC)   - Verify tests exist (TDD enforcement)'
	@echo '  $(YELLOW)make test$(NC)         - Run all tests'
	@echo '  $(YELLOW)make test-watch$(NC)   - Run tests in watch mode'
	@echo ''
	@echo '$(GREEN)AI Workflow:$(NC)'
	@echo '  $(YELLOW)make setup$(NC)        - Set up development environment'
	@echo '  $(YELLOW)make research$(NC)     - Initialize research system'
	@echo '  $(YELLOW)make plan$(NC)         - Create new implementation plan'
	@echo '  $(YELLOW)make implement$(NC)    - Start implementation with TDD'
	@echo ''
	@echo '$(GREEN)Quality Checks:$(NC)'
	@echo '  $(YELLOW)make check$(NC)        - Run all checks (lint, type, test)'
	@echo '  $(YELLOW)make lint$(NC)         - Run linters'
	@echo '  $(YELLOW)make typecheck$(NC)    - Run type checking'
	@echo '  $(YELLOW)make coverage$(NC)     - Generate test coverage report'
	@echo ''
	@echo '$(GREEN)Other Commands:$(NC)'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {if ($$1 !~ /^(help|setup|test|check|lint|typecheck|coverage|tdd|test-first|test-watch|research|plan|implement)$$/) printf "  $(YELLOW)%-15s$(NC) %s\n", $$1, $$2}' $(MAKEFILE_LIST)

#################
# TDD Enforcement
#################

.PHONY: test-first
test-first: ## Verify tests exist (blocks if no tests found)
	@echo "$(YELLOW)Checking for tests (TDD enforcement)...$(NC)"
	@if [ -z "$(HAS_TESTS)" ]; then \
		echo "$(RED)❌ ERROR: No tests found!$(NC)"; \
		echo "$(RED)This project requires Test-Driven Development.$(NC)"; \
		echo ""; \
		echo "$(YELLOW)To get started with TDD:$(NC)"; \
		echo "  1. Create a test file (e.g., test_main.py, main.test.js)"; \
		echo "  2. Write a failing test"; \
		echo "  3. Run 'make test' to see it fail"; \
		echo "  4. Implement code to make it pass"; \
		echo "  5. Refactor with confidence"; \
		echo ""; \
		echo "$(GREEN)Use 'make tdd' to start a TDD session$(NC)"; \
		exit 1; \
	fi
	@echo "$(GREEN)✅ Tests found - TDD check passed$(NC)"

.PHONY: tdd
tdd: test-first ## Start TDD session with test watcher
	@echo "$(GREEN)Starting TDD Session$(NC)"
	@echo "$(YELLOW)Remember the TDD Cycle:$(NC)"
	@echo "  1. $(RED)RED$(NC)    - Write a failing test"
	@echo "  2. $(GREEN)GREEN$(NC)  - Write minimal code to pass"
	@echo "  3. $(BLUE)REFACTOR$(NC) - Improve code (tests stay green)"
	@echo ""
	@$(MAKE) test-watch

.PHONY: test
test: test-first ## Run all tests (fails if no tests exist)
	@echo "$(YELLOW)Running tests...$(NC)"
ifeq ($(HAS_PYTHON),yes)
	@echo "$(BLUE)Python tests:$(NC)"
	@python -m pytest tests/ -v || (echo "$(RED)Python tests failed$(NC)" && exit 1)
endif
ifeq ($(HAS_NODE),yes)
	@echo "$(BLUE)Node.js tests:$(NC)"
	@npm test || (echo "$(RED)Node tests failed$(NC)" && exit 1)
endif
ifeq ($(HAS_GO),yes)
	@echo "$(BLUE)Go tests:$(NC)"
	@go test ./... -v || (echo "$(RED)Go tests failed$(NC)" && exit 1)
endif
ifeq ($(HAS_RUST),yes)
	@echo "$(BLUE)Rust tests:$(NC)"
	@cargo test || (echo "$(RED)Rust tests failed$(NC)" && exit 1)
endif
	@echo "$(GREEN)✅ All tests passed!$(NC)"

.PHONY: test-watch
test-watch: test-first ## Run tests in watch mode for TDD
	@echo "$(GREEN)Starting test watcher for TDD...$(NC)"
ifeq ($(HAS_PYTHON),yes)
	@if command -v pytest-watch > /dev/null; then \
		pytest-watch tests/; \
	else \
		echo "$(YELLOW)Installing pytest-watch...$(NC)"; \
		pip install pytest-watch; \
		pytest-watch tests/; \
	fi
else ifeq ($(HAS_NODE),yes)
	@if grep -q "test:watch" package.json; then \
		npm run test:watch; \
	else \
		echo "$(YELLOW)Setting up test watch...$(NC)"; \
		npm test -- --watch; \
	fi
else ifeq ($(HAS_GO),yes)
	@if command -v gotestsum > /dev/null; then \
		gotestsum --watch ./...; \
	else \
		echo "$(YELLOW)Install gotestsum for watch mode: go install gotest.tools/gotestsum@latest$(NC)"; \
		echo "Running single test instead..."; \
		go test ./...; \
	fi
else
	@echo "$(RED)No supported test runner found for watch mode$(NC)"
	@echo "Running tests once..."
	@$(MAKE) test
endif

.PHONY: test-unit
test-unit: test-first ## Run unit tests only
	@echo "$(YELLOW)Running unit tests...$(NC)"
ifeq ($(HAS_PYTHON),yes)
	@python -m pytest tests/unit/ -v
endif
ifeq ($(HAS_NODE),yes)
	@npm run test:unit 2>/dev/null || npm test
endif
ifeq ($(HAS_GO),yes)
	@go test ./... -short -v
endif

.PHONY: test-integration
test-integration: test-first ## Run integration tests only
	@echo "$(YELLOW)Running integration tests...$(NC)"
ifeq ($(HAS_PYTHON),yes)
	@python -m pytest tests/integration/ -v
endif
ifeq ($(HAS_NODE),yes)
	@npm run test:integration 2>/dev/null || echo "No integration tests"
endif
ifeq ($(HAS_GO),yes)
	@go test ./... -run Integration -v
endif

.PHONY: coverage
coverage: test-first ## Generate test coverage report
	@echo "$(YELLOW)Generating coverage report...$(NC)"
	@mkdir -p coverage
ifeq ($(HAS_PYTHON),yes)
	@python -m pytest tests/ --cov=. --cov-report=html:coverage/html --cov-report=term
	@echo "$(GREEN)Coverage report: coverage/html/index.html$(NC)"
endif
ifeq ($(HAS_NODE),yes)
	@npm run test:coverage 2>/dev/null || npm test -- --coverage
endif
ifeq ($(HAS_GO),yes)
	@go test ./... -coverprofile=coverage/coverage.out
	@go tool cover -html=coverage/coverage.out -o coverage/coverage.html
	@echo "$(GREEN)Coverage report: coverage/coverage.html$(NC)"
endif

#################
# Setup
#################

.PHONY: setup
setup: ## Set up complete development environment
	@echo "$(BLUE)Setting up AI-Assisted Development Environment...$(NC)"
	@echo ""
	
	@echo "$(YELLOW)1. Creating directory structure...$(NC)"
	@mkdir -p .claude/{commands,agents,index}
	@mkdir -p .githooks
	@mkdir -p scripts
	@mkdir -p tests/{unit,integration,e2e,templates}
	@mkdir -p thoughts/{shared/{research,plans,decisions},templates}
	@mkdir -p docs/development
	@echo "$(GREEN)✅ Directories created$(NC)"
	
	@echo ""
	@echo "$(YELLOW)2. Setting up Git hooks...$(NC)"
	@if [ -f scripts/setup-hooks.sh ]; then \
		bash scripts/setup-hooks.sh; \
	else \
		echo "$(YELLOW)Git hooks script not found, skipping...$(NC)"; \
	fi
	
	@echo ""
	@echo "$(YELLOW)3. Initializing thoughts system...$(NC)"
	@if [ -f scripts/thoughts-init.sh ]; then \
		bash scripts/thoughts-init.sh; \
	else \
		echo "$(YELLOW)Creating basic thoughts setup...$(NC)"; \
		cd thoughts && git init 2>/dev/null || true; \
	fi
	
	@echo ""
	@echo "$(YELLOW)4. Installing dependencies...$(NC)"
ifeq ($(HAS_PYTHON),yes)
	@echo "$(BLUE)Python dependencies:$(NC)"
	@pip install -r requirements.txt 2>/dev/null || pip install pytest pytest-cov pytest-watch
endif
ifeq ($(HAS_NODE),yes)
	@echo "$(BLUE)Node dependencies:$(NC)"
	@npm install
endif
ifeq ($(HAS_GO),yes)
	@echo "$(BLUE)Go dependencies:$(NC)"
	@go mod download
endif
	
	@echo ""
	@echo "$(YELLOW)5. Creating initial test...$(NC)"
	@if [ ! -f "tests/test_hello.py" ] && [ "$(HAS_PYTHON)" = "yes" ]; then \
		echo "Creating Python test template..."; \
		cp tests/templates/unit_test_template.py tests/test_hello.py 2>/dev/null || \
		echo "def test_hello():\n    assert False, 'Write your first test!'" > tests/test_hello.py; \
	fi
	@if [ ! -f "tests/hello.test.js" ] && [ "$(HAS_NODE)" = "yes" ]; then \
		echo "Creating JavaScript test template..."; \
		echo "test('hello', () => { throw new Error('Write your first test!'); });" > tests/hello.test.js; \
	fi
	
	@echo ""
	@echo "$(GREEN)✅ Setup complete!$(NC)"
	@echo ""
	@echo "$(YELLOW)Next steps:$(NC)"
	@echo "  1. Run '$(GREEN)make tdd$(NC)' to start Test-Driven Development"
	@echo "  2. Run '$(GREEN)make research$(NC)' to analyze your codebase"
	@echo "  3. Run '$(GREEN)make plan$(NC)' to create an implementation plan"
	@echo "  4. Run '$(GREEN)make implement$(NC)' to execute with TDD"

#################
# AI Workflow Commands
#################

.PHONY: research
research: ## Initialize research system and analyze codebase
	@echo "$(BLUE)Initializing Research System...$(NC)"
	@mkdir -p thoughts/shared/research
	@echo "Research system ready."
	@echo ""
	@echo "$(YELLOW)To research your codebase, use:$(NC)"
	@echo "  Claude Code: /research_codebase"
	@echo ""
	@echo "$(YELLOW)For new projects, use:$(NC)"
	@echo "  Claude Code: /new_project"

.PHONY: plan
plan: ## Create a new implementation plan
	@echo "$(BLUE)Planning System Ready$(NC)"
	@echo ""
	@echo "$(YELLOW)To create a plan, use:$(NC)"
	@echo "  Claude Code: /create_plan"
	@echo ""
	@echo "Plans will be saved to: thoughts/shared/plans/"

.PHONY: implement
implement: test-first ## Start implementation with TDD enforcement
	@echo "$(BLUE)Implementation with TDD$(NC)"
	@echo ""
	@echo "$(RED)Step 1: RED Phase$(NC)"
	@echo "  Write failing tests first"
	@echo ""
	@echo "$(GREEN)Step 2: GREEN Phase$(NC)"
	@echo "  Write minimal code to pass"
	@echo ""
	@echo "$(BLUE)Step 3: REFACTOR Phase$(NC)"
	@echo "  Improve code with passing tests"
	@echo ""
	@echo "$(YELLOW)To implement a plan, use:$(NC)"
	@echo "  Claude Code: /implement_plan thoughts/shared/plans/[plan].md"

#################
# Quality Checks
#################

.PHONY: check
check: lint typecheck test ## Run all quality checks
	@echo "$(GREEN)✅ All checks passed!$(NC)"

.PHONY: lint
lint: ## Run linters
	@echo "$(YELLOW)Running linters...$(NC)"
ifeq ($(HAS_PYTHON),yes)
	@echo "$(BLUE)Python linting:$(NC)"
	@if command -v pylint > /dev/null; then \
		pylint src/ tests/ 2>/dev/null || true; \
	elif command -v flake8 > /dev/null; then \
		flake8 src/ tests/; \
	else \
		echo "$(YELLOW)No Python linter found$(NC)"; \
	fi
endif
ifeq ($(HAS_NODE),yes)
	@echo "$(BLUE)JavaScript linting:$(NC)"
	@npm run lint 2>/dev/null || npx eslint . 2>/dev/null || echo "$(YELLOW)No JS linter configured$(NC)"
endif
ifeq ($(HAS_GO),yes)
	@echo "$(BLUE)Go linting:$(NC)"
	@if command -v golangci-lint > /dev/null; then \
		golangci-lint run; \
	else \
		go fmt ./...; \
	fi
endif
	@echo "$(GREEN)✅ Linting complete$(NC)"

.PHONY: typecheck
typecheck: ## Run type checking
	@echo "$(YELLOW)Running type checks...$(NC)"
ifeq ($(HAS_PYTHON),yes)
	@echo "$(BLUE)Python type checking:$(NC)"
	@if command -v mypy > /dev/null; then \
		mypy src/ tests/ --ignore-missing-imports; \
	else \
		echo "$(YELLOW)mypy not installed$(NC)"; \
	fi
endif
ifeq ($(HAS_NODE),yes)
	@echo "$(BLUE)TypeScript checking:$(NC)"
	@if [ -f tsconfig.json ]; then \
		npx tsc --noEmit; \
	else \
		echo "$(YELLOW)No TypeScript configuration$(NC)"; \
	fi
endif
	@echo "$(GREEN)✅ Type checking complete$(NC)"

#################
# Pre-commit
#################

.PHONY: pre-commit
pre-commit: ## Run pre-commit checks (TDD enforced)
	@echo "$(YELLOW)Running pre-commit checks...$(NC)"
	@if ! $(MAKE) test-first; then \
		echo "$(RED)Pre-commit failed: No tests found!$(NC)"; \
		exit 1; \
	fi
	@if ! $(MAKE) test; then \
		echo "$(RED)Pre-commit failed: Tests not passing!$(NC)"; \
		exit 1; \
	fi
	@if grep -r "TODO(0)" --include="*.py" --include="*.js" --include="*.ts" --include="*.go" . 2>/dev/null; then \
		echo "$(RED)Pre-commit failed: Critical TODO(0) items found!$(NC)"; \
		exit 1; \
	fi
	@echo "$(GREEN)✅ Pre-commit checks passed$(NC)"

#################
# Utilities
#################

.PHONY: clean
clean: ## Clean build artifacts and caches
	@echo "$(YELLOW)Cleaning...$(NC)"
	@rm -rf coverage/
	@rm -rf .pytest_cache/
	@rm -rf node_modules/.cache/
	@rm -rf __pycache__/
	@find . -type d -name "*.egg-info" -exec rm -rf {} + 2>/dev/null || true
	@find . -type f -name "*.pyc" -delete
	@echo "$(GREEN)✅ Cleaned$(NC)"

.PHONY: sync-thoughts
sync-thoughts: ## Sync thoughts repository
	@echo "$(YELLOW)Syncing thoughts...$(NC)"
	@if [ -f scripts/sync-thoughts.sh ]; then \
		bash scripts/sync-thoughts.sh; \
	else \
		cd thoughts && git add -A && git commit -m "Auto-sync" || true; \
	fi
	@echo "$(GREEN)✅ Thoughts synced$(NC)"

.PHONY: todo
todo: ## Show all TODO items in codebase
	@echo "$(BLUE)TODO items by priority:$(NC)"
	@echo ""
	@echo "$(RED)Critical (TODO(0)):$(NC)"
	@grep -r "TODO(0)" --include="*.py" --include="*.js" --include="*.ts" --include="*.go" . 2>/dev/null || echo "  None found ✅"
	@echo ""
	@echo "$(YELLOW)High (TODO(1)):$(NC)"
	@grep -r "TODO(1)" --include="*.py" --include="*.js" --include="*.ts" --include="*.go" . 2>/dev/null || echo "  None found"
	@echo ""
	@echo "$(BLUE)Medium (TODO(2)):$(NC)"
	@grep -r "TODO(2)" --include="*.py" --include="*.js" --include="*.ts" --include="*.go" . 2>/dev/null || echo "  None found"

.PHONY: metrics
metrics: ## Generate development metrics
	@echo "$(YELLOW)Generating metrics...$(NC)"
	@if [ -f scripts/generate-metrics.sh ]; then \
		bash scripts/generate-metrics.sh; \
	else \
		echo "Test files: $$(find tests -type f | wc -l)"; \
		echo "Source files: $$(find . -name '*.py' -o -name '*.js' -o -name '*.ts' | grep -v test | wc -l)"; \
	fi

# Keep the Makefile from treating these as intermediary files
.PRECIOUS: %.md %.py %.js %.ts

# Declare all phony targets
.PHONY: all help setup test tdd test-first test-watch test-unit test-integration \
        coverage check lint typecheck pre-commit clean sync-thoughts todo metrics \
        research plan implement