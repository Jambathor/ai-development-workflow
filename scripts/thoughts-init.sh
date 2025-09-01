#!/bin/bash
# Initialize thoughts system for persistent AI knowledge

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Initializing Thoughts System for AI Knowledge Persistence...${NC}"
echo ""

# Create thoughts directory structure
echo -e "${YELLOW}Creating thoughts directories...${NC}"
mkdir -p thoughts/{shared/{research,plans,decisions},templates,archive}

# Initialize thoughts as a separate Git repository
if [ ! -d "thoughts/.git" ]; then
    echo -e "${YELLOW}Initializing thoughts Git repository...${NC}"
    cd thoughts
    git init
    git config user.name "AI Research System"
    git config user.email "ai@localhost"
    
    # Create README
    cat > README.md << 'EOF'
# Thoughts Repository

This repository contains AI-generated research, plans, and decisions for this project.
It's maintained separately from the main codebase to preserve knowledge across AI sessions.

## Structure

- `shared/research/` - Codebase analysis and research documents
- `shared/plans/` - Implementation plans with TDD specifications
- `shared/decisions/` - Architectural decisions and rationale
- `templates/` - Document templates
- `archive/` - Completed or deprecated documents

## Usage

Documents are automatically created by AI commands:
- `/research_codebase` - Creates research documents
- `/create_plan` - Creates implementation plans
- `/new_project` - Creates project specifications

## Format

All documents use YAML frontmatter for metadata:

```yaml
---
date: ISO timestamp
researcher: AI or human name
topic: Document topic
tags: [relevant, tags]
status: draft|in-progress|complete
---
```

## Searching

The `.claude/index/` directory contains hard links for AI tool access.
EOF
    
    # Create .gitignore
    cat > .gitignore << 'EOF'
# Temporary files
*.tmp
*.swp
.DS_Store

# Don't commit archived items by default
archive/*.md
EOF
    
    # Initial commit
    git add README.md .gitignore
    git commit -m "Initialize thoughts repository"
    cd ..
    echo -e "${GREEN}✅ Thoughts repository initialized${NC}"
else
    echo -e "${YELLOW}Thoughts repository already exists${NC}"
fi

# Create searchable index for AI tools
echo -e "${YELLOW}Creating searchable index...${NC}"
mkdir -p .claude/index

# Function to create index
create_index() {
    # Remove old index
    rm -rf .claude/index/*
    
    # Create hard links for all markdown files
    find thoughts -type f -name "*.md" | while read -r file; do
        dir=$(dirname "$file")
        mkdir -p ".claude/index/$dir"
        # Try hard link first, fall back to copy
        ln "$file" ".claude/index/$file" 2>/dev/null || cp "$file" ".claude/index/$file"
    done
}

create_index
echo -e "${GREEN}✅ Searchable index created${NC}"

# Create research template
if [ ! -f "thoughts/templates/research_template.md" ]; then
    echo -e "${YELLOW}Creating research template...${NC}"
    cat > thoughts/templates/research_template.md << 'EOF'
---
date: [ISO timestamp]
researcher: [AI or Human name]
topic: "[Research topic]"
tags: [research, architecture, testing, patterns]
status: draft
---

# Research: [Topic Name]

## Research Question
[What specific question are we trying to answer?]

## Executive Summary
[2-3 sentence summary of findings]

## Detailed Findings

### [Category 1]
[Detailed findings with code references]

### [Category 2]
[Detailed findings with code references]

## Code References
- `file/path.ext:123` - [Description]
- `file/path.ext:456` - [Description]

## Testing Implications
[How should this be tested? TDD opportunities?]

## Implementation Considerations
[Technical decisions and tradeoffs]

## Recommendations
1. [Action item 1]
2. [Action item 2]

## Open Questions
[Questions that need human input]
EOF
    echo -e "${GREEN}✅ Research template created${NC}"
fi

# Create plan template
if [ ! -f "thoughts/templates/plan_template.md" ]; then
    echo -e "${YELLOW}Creating plan template...${NC}"
    cat > thoughts/templates/plan_template.md << 'EOF'
---
date: [ISO timestamp]
planner: [AI or Human name]
feature: "[Feature name]"
tags: [planning, tdd, implementation]
status: draft
estimated_time: [hours]
---

# [Feature Name] Implementation Plan

## Overview
[Brief description of what we're implementing and why]

## Test Specifications (TDD)

### Test Scenarios
1. **Happy Path Test**
   - Input: [Test input]
   - Expected: [Expected output]
   - File: `tests/test_feature.py`

2. **Error Handling Test**
   - Scenario: [Error condition]
   - Expected: [Error behavior]
   - File: `tests/test_feature_errors.py`

3. **Edge Case Test**
   - Condition: [Edge case]
   - Expected: [Behavior]
   - File: `tests/test_feature_edge.py`

## Implementation Phases

### Phase 1: RED (Write Failing Tests)
Duration: 30 minutes

```python
# tests/test_feature.py
def test_feature_works():
    """Test should fail initially"""
    result = feature_function(input)
    assert result == expected
```

### Phase 2: GREEN (Minimal Implementation)
Duration: 2 hours

```python
# src/feature.py
def feature_function(input):
    """Minimal code to pass tests"""
    return expected
```

### Phase 3: REFACTOR (Improve Code)
Duration: 1 hour

- Extract methods
- Add type hints
- Improve naming
- Add documentation

## Success Criteria

### Automated Verification:
- [ ] All tests pass: `make test`
- [ ] Coverage > 80%: `make coverage`
- [ ] No linting errors: `make lint`
- [ ] Type checking passes: `make typecheck`

### Manual Verification:
- [ ] Feature works in real environment
- [ ] Performance is acceptable
- [ ] Error messages are helpful
- [ ] Documentation is clear

## References
- Research: `thoughts/shared/research/[research].md`
- Similar implementation: `src/similar/feature.py`
EOF
    echo -e "${GREEN}✅ Plan template created${NC}"
fi

# Create sync script
cat > scripts/sync-thoughts.sh << 'EOF'
#!/bin/bash
# Sync thoughts repository and update index

set -e

echo "Syncing thoughts repository..."

cd thoughts

# Check if there are changes
if [ -n "$(git status --porcelain)" ]; then
    # Add all changes
    git add -A
    
    # Create commit message
    commit_msg="Auto-sync: $(date '+%Y-%m-%d %H:%M:%S')"
    
    # Check if there are specific file types
    if git diff --cached --name-only | grep -q "research"; then
        commit_msg="Research update: $(date '+%Y-%m-%d %H:%M:%S')"
    elif git diff --cached --name-only | grep -q "plans"; then
        commit_msg="Plan update: $(date '+%Y-%m-%d %H:%M:%S')"
    elif git diff --cached --name-only | grep -q "decisions"; then
        commit_msg="Decision update: $(date '+%Y-%m-%d %H:%M:%S')"
    fi
    
    # Commit changes
    git commit -m "$commit_msg"
    echo "✅ Changes committed"
else
    echo "No changes to sync"
fi

cd ..

# Update searchable index
echo "Updating searchable index..."
rm -rf .claude/index/*
find thoughts -type f -name "*.md" | while read -r file; do
    dir=$(dirname "$file")
    mkdir -p ".claude/index/$dir"
    ln "$file" ".claude/index/$file" 2>/dev/null || cp "$file" ".claude/index/$file"
done

echo "✅ Thoughts sync complete"
EOF

chmod +x scripts/sync-thoughts.sh
echo -e "${GREEN}✅ Sync script created${NC}"

echo ""
echo -e "${GREEN}=== Thoughts System Initialized ===${NC}"
echo ""
echo "The thoughts system provides:"
echo "  • Persistent knowledge across AI sessions"
echo "  • Searchable index for AI tools"
echo "  • Version control for research and plans"
echo "  • Templates for consistent documentation"
echo ""
echo "Commands:"
echo "  • Sync thoughts: ${YELLOW}bash scripts/sync-thoughts.sh${NC}"
echo "  • View thoughts: ${YELLOW}cd thoughts && git log --oneline${NC}"
echo ""
echo -e "${BLUE}Ready for AI-assisted development!${NC}"