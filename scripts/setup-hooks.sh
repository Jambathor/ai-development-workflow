#!/bin/bash
# Setup script for Git hooks

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Setting up Git hooks for TDD enforcement...${NC}"

# Make hooks executable
chmod +x .githooks/*

# Configure Git to use our hooks directory
git config core.hooksPath .githooks

echo -e "${GREEN}✅ Git hooks installed successfully${NC}"
echo ""
echo "Hooks installed:"
echo "  - pre-commit: Enforces TDD (tests must exist and pass)"
echo ""
echo "To bypass hooks in emergency (not recommended):"
echo "  git commit --no-verify"
echo ""
echo -e "${YELLOW}Remember: Always write tests first! (TDD)${NC}"