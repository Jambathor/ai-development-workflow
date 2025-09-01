#!/bin/bash
# Generate development metrics for TDD and code quality

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Generating Development Metrics...${NC}"
echo ""

# Create metrics file
METRICS_FILE="metrics.md"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

cat > "$METRICS_FILE" << EOF
# Development Metrics Report

**Generated**: $DATE

## Test Metrics

EOF

# Count test files
TEST_COUNT=$(find . -type f \( -name "*test*" -o -name "*spec*" \) -not -path "*/node_modules/*" -not -path "*/.git/*" | wc -l)
echo "### Test Files: $TEST_COUNT" >> "$METRICS_FILE"

# Count source files
SRC_COUNT=0
if [ -d "src" ]; then
    SRC_COUNT=$(find src -type f \( -name "*.py" -o -name "*.js" -o -name "*.ts" -o -name "*.go" \) | wc -l)
elif [ -d "lib" ]; then
    SRC_COUNT=$(find lib -type f \( -name "*.py" -o -name "*.js" -o -name "*.ts" -o -name "*.go" \) | wc -l)
else
    SRC_COUNT=$(find . -type f \( -name "*.py" -o -name "*.js" -o -name "*.ts" -o -name "*.go" \) -not -path "*/test*" -not -path "*/node_modules/*" -not -path "*/.git/*" | wc -l)
fi
echo "### Source Files: $SRC_COUNT" >> "$METRICS_FILE"

# Calculate test-to-code ratio
if [ "$SRC_COUNT" -gt 0 ]; then
    RATIO=$(echo "scale=2; $TEST_COUNT / $SRC_COUNT" | bc 2>/dev/null || echo "N/A")
    echo "### Test-to-Code Ratio: $RATIO" >> "$METRICS_FILE"
    
    if (( $(echo "$RATIO > 1" | bc -l 2>/dev/null || echo 0) )); then
        echo -e "${GREEN}✅ Good test coverage (ratio > 1.0)${NC}"
    elif (( $(echo "$RATIO > 0.5" | bc -l 2>/dev/null || echo 0) )); then
        echo -e "${YELLOW}⚠️  Moderate test coverage (ratio: $RATIO)${NC}"
    else
        echo -e "${RED}❌ Low test coverage (ratio: $RATIO)${NC}"
    fi
else
    echo "### Test-to-Code Ratio: No source files found" >> "$METRICS_FILE"
fi

echo "" >> "$METRICS_FILE"

# Check for coverage reports
echo "## Coverage Report" >> "$METRICS_FILE"
if [ -f "coverage.xml" ]; then
    COVERAGE=$(grep -oP 'line-rate="[0-9.]+' coverage.xml | grep -oP '[0-9.]+' | head -1)
    COVERAGE_PCT=$(echo "$COVERAGE * 100" | bc 2>/dev/null || echo "0")
    echo "### Line Coverage: ${COVERAGE_PCT}%" >> "$METRICS_FILE"
elif [ -f ".coverage" ]; then
    echo "### Coverage data found (run 'make coverage' for report)" >> "$METRICS_FILE"
else
    echo "### No coverage data (run 'make coverage' to generate)" >> "$METRICS_FILE"
fi

echo "" >> "$METRICS_FILE"

# TODO Analysis
echo "## TODO Analysis" >> "$METRICS_FILE"
echo "" >> "$METRICS_FILE"

TODO_0=$(grep -r "TODO(0)" --include="*.py" --include="*.js" --include="*.ts" --include="*.go" . 2>/dev/null | wc -l)
TODO_1=$(grep -r "TODO(1)" --include="*.py" --include="*.js" --include="*.ts" --include="*.go" . 2>/dev/null | wc -l)
TODO_2=$(grep -r "TODO(2)" --include="*.py" --include="*.js" --include="*.ts" --include="*.go" . 2>/dev/null | wc -l)
TODO_3=$(grep -r "TODO(3)" --include="*.py" --include="*.js" --include="*.ts" --include="*.go" . 2>/dev/null | wc -l)
TODO_4=$(grep -r "TODO(4)" --include="*.py" --include="*.js" --include="*.ts" --include="*.go" . 2>/dev/null | wc -l)
PERF=$(grep -r "PERF" --include="*.py" --include="*.js" --include="*.ts" --include="*.go" . 2>/dev/null | wc -l)

cat >> "$METRICS_FILE" << EOF
| Priority | Count | Status |
|----------|-------|--------|
| TODO(0) Critical | $TODO_0 | $([ $TODO_0 -eq 0 ] && echo "✅" || echo "❌ MUST FIX") |
| TODO(1) High | $TODO_1 | $([ $TODO_1 -lt 5 ] && echo "✅" || echo "⚠️") |
| TODO(2) Medium | $TODO_2 | - |
| TODO(3) Low | $TODO_3 | - |
| TODO(4) Questions | $TODO_4 | - |
| PERF Optimization | $PERF | - |
EOF

# Check for critical TODOs
if [ "$TODO_0" -gt 0 ]; then
    echo -e "${RED}❌ Critical TODO(0) items found! These block commits.${NC}"
fi

echo "" >> "$METRICS_FILE"

# TDD Compliance Check
echo "## TDD Compliance" >> "$METRICS_FILE"
echo "" >> "$METRICS_FILE"

# Check recent commits for TDD markers
if git log --oneline -10 2>/dev/null | grep -q "TDD:\|RED\|GREEN\|REFACTOR"; then
    echo "✅ Recent commits show TDD practices" >> "$METRICS_FILE"
else
    echo "⚠️  No TDD markers in recent commits" >> "$METRICS_FILE"
fi

# Check for test-first commits
if git log --oneline -20 2>/dev/null | grep -qi "test.*first\|failing test\|red phase"; then
    echo "✅ Evidence of test-first development" >> "$METRICS_FILE"
else
    echo "⚠️  No clear test-first commits found" >> "$METRICS_FILE"
fi

echo "" >> "$METRICS_FILE"

# File Size Analysis
echo "## Code Complexity Indicators" >> "$METRICS_FILE"
echo "" >> "$METRICS_FILE"

# Find large files (potential complexity)
echo "### Large Files (>300 lines)" >> "$METRICS_FILE"
find . -type f \( -name "*.py" -o -name "*.js" -o -name "*.ts" -o -name "*.go" \) -not -path "*/node_modules/*" -not -path "*/.git/*" -not -path "*/test*" -exec wc -l {} \; | sort -rn | head -5 | while read lines file; do
    if [ "$lines" -gt 300 ]; then
        echo "- $file: $lines lines ⚠️" >> "$METRICS_FILE"
    fi
done

echo "" >> "$METRICS_FILE"

# Git Statistics
echo "## Git Statistics" >> "$METRICS_FILE"
echo "" >> "$METRICS_FILE"

if [ -d ".git" ]; then
    TOTAL_COMMITS=$(git rev-list --count HEAD 2>/dev/null || echo "0")
    echo "### Total Commits: $TOTAL_COMMITS" >> "$METRICS_FILE"
    
    # Recent activity
    COMMITS_TODAY=$(git log --since="1 day ago" --oneline 2>/dev/null | wc -l)
    COMMITS_WEEK=$(git log --since="1 week ago" --oneline 2>/dev/null | wc -l)
    echo "### Commits Today: $COMMITS_TODAY" >> "$METRICS_FILE"
    echo "### Commits This Week: $COMMITS_WEEK" >> "$METRICS_FILE"
fi

echo "" >> "$METRICS_FILE"

# Quality Score Calculation
echo "## Quality Score" >> "$METRICS_FILE"
echo "" >> "$METRICS_FILE"

SCORE=100

# Deduct points for issues
[ "$TODO_0" -gt 0 ] && SCORE=$((SCORE - 30))
[ "$TEST_COUNT" -eq 0 ] && SCORE=$((SCORE - 50))
if [ "$SRC_COUNT" -gt 0 ] && [ "$TEST_COUNT" -gt 0 ]; then
    if (( $(echo "$RATIO < 0.5" | bc -l 2>/dev/null || echo 0) )); then
        SCORE=$((SCORE - 20))
    fi
fi
[ "$TODO_1" -gt 10 ] && SCORE=$((SCORE - 10))

echo "### Overall Score: $SCORE/100" >> "$METRICS_FILE"

if [ "$SCORE" -ge 80 ]; then
    echo "### Grade: A - Excellent! 🎉" >> "$METRICS_FILE"
    echo -e "${GREEN}Grade: A - Excellent! 🎉${NC}"
elif [ "$SCORE" -ge 60 ]; then
    echo "### Grade: B - Good 👍" >> "$METRICS_FILE"
    echo -e "${GREEN}Grade: B - Good 👍${NC}"
elif [ "$SCORE" -ge 40 ]; then
    echo "### Grade: C - Needs Improvement ⚠️" >> "$METRICS_FILE"
    echo -e "${YELLOW}Grade: C - Needs Improvement ⚠️${NC}"
else
    echo "### Grade: F - Critical Issues ❌" >> "$METRICS_FILE"
    echo -e "${RED}Grade: F - Critical Issues ❌${NC}"
fi

echo "" >> "$METRICS_FILE"

# Recommendations
echo "## Recommendations" >> "$METRICS_FILE"
echo "" >> "$METRICS_FILE"

if [ "$TEST_COUNT" -eq 0 ]; then
    echo "1. **CRITICAL**: Add tests immediately! Run 'make tdd' to start." >> "$METRICS_FILE"
fi

if [ "$TODO_0" -gt 0 ]; then
    echo "2. **CRITICAL**: Fix TODO(0) items - they block commits!" >> "$METRICS_FILE"
fi

if [ "$SRC_COUNT" -gt 0 ] && (( $(echo "$RATIO < 1" | bc -l 2>/dev/null || echo 0) )); then
    echo "3. **Important**: Increase test coverage (current ratio: $RATIO)" >> "$METRICS_FILE"
fi

if [ "$TODO_1" -gt 5 ]; then
    echo "4. **Suggested**: Address high-priority TODO(1) items" >> "$METRICS_FILE"
fi

echo "" >> "$METRICS_FILE"
echo "---" >> "$METRICS_FILE"
echo "*Run 'make metrics' to regenerate this report*" >> "$METRICS_FILE"

# Display summary
echo ""
echo -e "${GREEN}✅ Metrics generated in $METRICS_FILE${NC}"
echo ""
echo "Summary:"
echo "  Test Files: $TEST_COUNT"
echo "  Source Files: $SRC_COUNT"
echo "  Test Ratio: $RATIO"
echo "  Quality Score: $SCORE/100"
echo ""

# Show critical issues
if [ "$TODO_0" -gt 0 ] || [ "$TEST_COUNT" -eq 0 ]; then
    echo -e "${RED}⚠️  Critical Issues Found:${NC}"
    [ "$TODO_0" -gt 0 ] && echo "  - TODO(0) items need immediate attention"
    [ "$TEST_COUNT" -eq 0 ] && echo "  - No tests found - start with 'make tdd'"
fi