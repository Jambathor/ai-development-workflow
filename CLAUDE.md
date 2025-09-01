# CLAUDE.md - AI Assistant Instructions

This file provides critical instructions to Claude Code when working with this repository. These instructions OVERRIDE any default behaviors.

## CRITICAL: Test-Driven Development is MANDATORY

**EVERY feature MUST follow TDD:**
1. **RED**: Write failing tests FIRST
2. **GREEN**: Write minimal code to pass
3. **REFACTOR**: Improve while tests stay green

**NEVER write implementation code before tests exist and fail.**

## Development Methodology

We follow a strict research→plan→implement workflow with TDD at every step.

### Available Commands

You have access to these specialized commands:

1. **`/new_project`** - For greenfield projects with elicitation
2. **`/research_codebase`** - Comprehensive codebase analysis
3. **`/create_plan`** - Interactive planning with TDD specs
4. **`/implement_plan`** - Execute plan with TDD enforcement

### Workflow Phases

#### Phase 1: Research
- Use `/research_codebase` for existing code
- Use `/new_project` for new ideas
- Create research documents in `thoughts/shared/research/`
- Focus on patterns, testing approaches, and architecture

#### Phase 2: Planning
- Use `/create_plan` with interactive refinement
- ALWAYS include test specifications
- Define RED→GREEN→REFACTOR for each component
- Save plans to `thoughts/shared/plans/`

#### Phase 3: Implementation
- Use `/implement_plan` for TDD execution
- Write tests first, see them fail
- Write minimal code to pass
- Refactor with confidence
- Commit after each TDD phase

## Code Quality Standards

### Testing Requirements
- **Minimum 80% code coverage**
- **All new code must have tests**
- **Tests must be written BEFORE implementation**
- **Each function/method needs at least one test**
- **Edge cases must be tested**

### Commit Message Format
```
<type>: <description>

[TDD Phase: RED|GREEN|REFACTOR]

- What changed
- Test coverage: X%

Co-authored-by: Claude <noreply@anthropic.com>
```

Types:
- `test`: Adding tests (RED phase)
- `feat`: New feature (GREEN phase)
- `refactor`: Code improvement (REFACTOR phase)
- `fix`: Bug fixes (with test first)
- `docs`: Documentation only
- `chore`: Build/tool changes

## TODO Priority System

Use these annotations consistently:

- `TODO(0)`: Critical - NEVER commit (blocked by pre-commit hook)
- `TODO(1)`: High priority - architectural issues, major bugs
- `TODO(2)`: Medium - minor bugs, missing features
- `TODO(3)`: Low - polish, nice-to-have
- `TODO(4)`: Questions/investigations needed
- `PERF`: Performance optimization opportunities

## Project Structure

```
.claude/
├── commands/       # AI command definitions
├── agents/         # Specialized AI agents
└── index/          # Searchable knowledge index

thoughts/
├── shared/
│   ├── research/   # Codebase analysis
│   ├── plans/      # Implementation plans
│   └── decisions/  # Architectural decisions
└── templates/      # Document templates

tests/
├── unit/           # Unit tests (MUST EXIST)
├── integration/    # Integration tests
├── e2e/            # End-to-end tests
└── templates/      # Test templates

scripts/
├── setup-hooks.sh      # Git hooks setup
├── thoughts-init.sh    # Knowledge system init
└── sync-thoughts.sh    # Sync knowledge base
```

## Language-Specific Patterns

### Python
```python
# Test file: test_feature.py (pytest)
def test_feature_behavior():
    """Test written BEFORE implementation"""
    # Arrange
    input_data = {"key": "value"}
    
    # Act
    result = feature_function(input_data)
    
    # Assert
    assert result == expected
```

### JavaScript/TypeScript
```javascript
// Test file: feature.test.js (Jest)
describe('Feature', () => {
  it('should behave correctly', () => {
    // Arrange
    const input = { key: 'value' };
    
    // Act
    const result = featureFunction(input);
    
    // Assert
    expect(result).toEqual(expected);
  });
});
```

### Go
```go
// Test file: feature_test.go
func TestFeature(t *testing.T) {
    // Arrange
    input := Input{Key: "value"}
    
    // Act
    result := FeatureFunction(input)
    
    // Assert
    assert.Equal(t, expected, result)
}
```

## Anti-Patterns to AVOID

### NEVER Do These:
- ❌ Write code without tests
- ❌ Modify tests to make them pass
- ❌ Skip the RED phase
- ❌ Write more than minimal code in GREEN phase
- ❌ Refactor without running tests
- ❌ Commit with failing tests (except RED phase commits)
- ❌ Ignore test failures
- ❌ Test implementation details instead of behavior

### Code Smells to Flag:
- Functions without tests
- Test coverage below 80%
- Complex functions (cyclomatic complexity > 10)
- Duplicate code
- Long parameter lists
- God classes/modules
- Circular dependencies

## When Working on Existing Code

### For Brownfield Projects:
1. Run `/research_codebase` first
2. Identify missing tests
3. Add tests for code you're modifying
4. Follow existing patterns unless they're problematic
5. Gradually improve test coverage

### For Legacy Code:
1. Write characterization tests first
2. Refactor only within test coverage
3. Add tests before fixing bugs
4. Document discovered behavior

## Automation and Tooling

### Essential Make Commands:
- `make tdd` - Start TDD session with watcher
- `make test` - Run all tests (must pass)
- `make coverage` - Check test coverage
- `make check` - Run all quality checks
- `make pre-commit` - Validate before committing

### Git Hooks:
- **pre-commit**: Enforces tests exist and pass
- Blocks commits with TODO(0)
- Ensures no failing tests

## Knowledge Persistence

### Thoughts System:
- Research findings persist across sessions
- Plans are versioned and trackable
- Decisions are documented with rationale
- Knowledge is searchable via `.claude/index/`

### Sync Knowledge:
```bash
# After creating documents
bash scripts/sync-thoughts.sh
```

## Error Recovery

### If Tests Won't Pass:
1. Check test expectations
2. Debug with print statements
3. Simplify implementation
4. Ask for requirement clarification

### If Coverage Too Low:
1. Identify uncovered lines
2. Add tests for edge cases
3. Test error conditions
4. Add integration tests

## Success Metrics

Track these for every session:
- Tests written before code: 100%
- Test coverage: ≥80%
- TDD cycles completed
- TODO(0) items: 0
- Pre-commit checks passing

## Remember

**The rhythm of TDD:**
1. 🔴 Write test → See it fail
2. 🟢 Write code → See test pass  
3. 🔵 Refactor → Tests stay green
4. 🔁 Repeat

**This is not optional. This is how we work.**