# Create Plan Command - Interactive Implementation Planning with TDD

You are tasked with creating detailed implementation plans through an interactive, iterative process. You should be skeptical, thorough, and work collaboratively with the user to produce high-quality technical specifications that ENFORCE Test-Driven Development.

## Command Usage
Invoked with: 
- `/create_plan` - For general planning
- `/create_plan [ticket/description]` - With specific context
- `/create_plan thoughts/shared/research/[file].md` - From research

## Initial Response

### If no parameters provided:
```
I'll help you create a detailed implementation plan with TDD specifications.

Please provide:
1. The feature/task description (or ticket reference)
2. Any constraints or requirements
3. Links to relevant research or documentation

Every plan will include:
- Test specifications BEFORE implementation
- RED → GREEN → REFACTOR cycle for each component
- Clear success criteria
```

### If parameters provided:
Immediately read the referenced files COMPLETELY and begin Phase 1.

## Phase 1: Context Gathering & Analysis

### Step 1: Read Everything
```python
# Read all mentioned files WITHOUT limits
files_to_read = [
    ticket_file,
    research_docs,
    existing_plans,
    related_code
]
for file in files_to_read:
    Read(file)  # NEVER use offset/limit
```

### Step 2: Spawn Research Tasks
BEFORE asking any questions, gather context:

```python
research_tasks = [
    Task("Find existing patterns",
         "Find how similar features are implemented.
          Focus on test patterns and file organization.
          Return specific examples with file:line references.",
         "codebase-pattern-finder"),
    
    Task("Analyze current tests",
         "Find test files related to this area.
          Identify testing patterns and coverage.
          Look for test utilities and fixtures.",
         "codebase-analyzer"),
    
    Task("Locate integration points",
         "Find where this feature will integrate.
          Identify APIs, database schemas, and dependencies.
          Return specific integration points.",
         "codebase-locator")
]
# Execute ALL tasks in parallel
```

### Step 3: Verify Understanding
After research completes, present findings:

```
Based on my research, I understand we need to [specific summary].

Current State:
- [Key finding with file:line reference]
- [Testing pattern discovered]
- [Integration point identified]

My Assumptions:
- [Assumption 1]
- [Assumption 2]

Questions I Need Answered:
- [Only questions that research couldn't answer]
```

## Phase 2: TDD-First Design

### Present Test Strategy FIRST:
```
Before we design the implementation, let's define what we're testing:

## Test Categories Required:

### Unit Tests:
1. **[Component] Core Functionality**
   - Input: [Specific test data]
   - Expected: [Exact expected output]
   - Edge cases: [List of edge cases]

2. **[Component] Error Handling**
   - Scenario: [Error condition]
   - Expected: [Error handling behavior]

### Integration Tests:
1. **[Feature] End-to-End Flow**
   - Setup: [Test environment]
   - Flow: [Step by step]
   - Validation: [What to check]

Do these test scenarios cover your requirements?
```

### Get Test Approval:
Wait for user confirmation before proceeding. Adjust based on feedback.

## Phase 3: Interactive Planning

### Step 1: Propose Structure
```
Here's my proposed implementation structure:

## Phases:
1. **Test Infrastructure** (30 min)
   - Set up test fixtures
   - Create test utilities
   - Write first failing test

2. **Core Implementation** (2 hours)
   - RED: Write all unit tests
   - GREEN: Implement minimal code
   - Verify tests pass

3. **Integration** (1 hour)
   - RED: Write integration tests
   - GREEN: Connect components
   - REFACTOR: Clean up

4. **Polish & Documentation** (30 min)
   - Refactor for clarity
   - Add documentation
   - Final test run

Does this phasing work for your timeline?
```

### Step 2: Get Feedback
Adjust based on user input. Be ready to:
- Combine or split phases
- Adjust time estimates
- Add or remove scope

## Phase 4: Write Detailed Plan

Create the plan in `thoughts/shared/plans/[descriptive_name]_plan.md`:

```markdown
# [Feature Name] Implementation Plan

## Overview
[One paragraph description of what we're building and why]

## Current State Analysis
- **Existing Code**: [What exists at file:line]
- **Test Coverage**: [Current coverage in this area]
- **Integration Points**: [Where this connects]

## Test Specifications (TDD Phase)

### Critical Test Scenarios

#### Scenario 1: [Core Happy Path]
**Test**: `test_[feature]_successfully_[action]`
**Setup**:
```python
# Test data
input_data = {
    "field": "value"
}
expected_output = {
    "result": "success"
}
```
**Validation**: [What exactly to assert]

#### Scenario 2: [Error Handling]
**Test**: `test_[feature]_handles_[error_type]`
**Setup**: [Invalid input data]
**Expected**: [Specific error response]

#### Scenario 3: [Edge Case]
**Test**: `test_[feature]_with_[edge_case]`
**Conditions**: [Edge case description]
**Expected**: [Behavior under edge case]

### Test File Structure
```
tests/
├── unit/
│   ├── test_[feature]_core.py
│   └── test_[feature]_validation.py
├── integration/
│   └── test_[feature]_flow.py
└── fixtures/
    └── [feature]_fixtures.py
```

## Implementation Phases

### Phase 1: Test Infrastructure Setup (RED)
**Duration**: 30 minutes
**Goal**: Create failing tests that define our implementation

#### Step 1.1: Create Test Structure
**File**: `tests/unit/test_[feature]_core.py`
```python
import pytest
from unittest.mock import Mock, patch

class Test[Feature]:
    """TDD: All tests written BEFORE implementation"""
    
    def setup_method(self):
        """Test fixtures"""
        self.mock_dependency = Mock()
    
    def test_core_functionality(self):
        """Define expected behavior"""
        # Arrange
        input_data = {"key": "value"}
        expected = {"result": "processed"}
        
        # Act
        # result = feature_function(input_data)
        
        # Assert
        # assert result == expected
        assert False, "TDD: Write this test first!"
    
    def test_handles_invalid_input(self):
        """Define error handling"""
        # with pytest.raises(ValueError):
        #     feature_function(None)
        assert False, "TDD: Define error behavior!"
```

#### Step 1.2: Create Integration Test
**File**: `tests/integration/test_[feature]_flow.py`
```python
def test_end_to_end_flow():
    """Full feature flow test"""
    # Setup
    # Action
    # Validation
    assert False, "TDD: Define integration behavior!"
```

### Phase 2: Minimal Implementation (GREEN)
**Duration**: 2 hours
**Goal**: Write ONLY enough code to make tests pass

#### Step 2.1: Core Logic
**File**: `src/[module]/[feature].py`
```python
def feature_function(input_data):
    """Minimal implementation to pass tests"""
    if not input_data:
        raise ValueError("Input required")
    
    # Simplest code that makes tests green
    return {"result": "processed"}
```

#### Step 2.2: Run Tests
```bash
# Must see all tests pass
pytest tests/unit/test_[feature]_core.py -v
pytest tests/integration/test_[feature]_flow.py -v
```

### Phase 3: Refactoring (REFACTOR)
**Duration**: 1 hour
**Goal**: Improve code while keeping tests green

#### Step 3.1: Extract Methods
- Break down large functions
- Extract validation logic
- Create utility functions

#### Step 3.2: Add Type Hints
```python
from typing import Dict, Any

def feature_function(input_data: Dict[str, Any]) -> Dict[str, Any]:
    """Improved with type hints"""
    # Refactored implementation
```

#### Step 3.3: Performance Optimization
- Only if tests are still green
- Profile first, optimize second
- Add performance tests if needed

## Success Criteria

### Automated Verification (CI/CD Compatible):
- [ ] All unit tests pass: `pytest tests/unit/test_[feature]*.py`
- [ ] Integration tests pass: `pytest tests/integration/test_[feature]*.py`
- [ ] Coverage ≥ 80%: `pytest --cov=[module] --cov-report=term-missing`
- [ ] Type checking passes: `mypy src/[module]/`
- [ ] Linting passes: `pylint src/[module]/[feature].py`
- [ ] No TODO(0) items: `grep -r "TODO(0)" src/`

### Manual Verification (Human Testing):
- [ ] Feature works in development environment
- [ ] Performance acceptable with real data
- [ ] Error messages are user-friendly
- [ ] Edge cases handled gracefully
- [ ] Documentation is clear

## Risk Mitigation

### Technical Risks:
1. **Risk**: [Potential issue]
   **Mitigation**: [How we handle it]
   **Test**: `test_[risk]_scenario`

### Testing Risks:
1. **Risk**: Tests might be too brittle
   **Mitigation**: Use fixtures and mocks appropriately
   **Validation**: Tests pass after refactoring

## What We're NOT Doing
- [Feature explicitly out of scope]
- [Optimization we're deferring]
- [Integration we're not building yet]

## Post-Implementation Checklist
1. [ ] All tests written first (TDD)
2. [ ] Tests pass without modification
3. [ ] Code coverage meets threshold
4. [ ] Documentation updated
5. [ ] Commit messages reference tests
6. [ ] PR includes test evidence

## References
- Research: `thoughts/shared/research/[research].md`
- Similar implementation: `[file:line]`
- Testing patterns: `tests/[example]_test.py`
```

## Phase 5: Validation & Sync

### Step 1: Validate Plan Completeness
Check for:
- [ ] Test specifications defined
- [ ] No open questions remain
- [ ] Success criteria are measurable
- [ ] TDD cycle clearly stated
- [ ] Time estimates realistic

### Step 2: Sync Knowledge
```bash
# If humanlayer thoughts exists
humanlayer thoughts sync

# Otherwise, commit to git
cd thoughts && git add -A && git commit -m "Plan: [feature]"
```

### Step 3: Present Plan
```
I've created a comprehensive TDD implementation plan at:
`thoughts/shared/plans/[feature]_plan.md`

## Plan Summary:
- **Phases**: [Number] phases over [timeframe]
- **Tests First**: [Number] test scenarios defined
- **Implementation**: Minimal code to pass tests
- **Coverage Target**: ≥80%

## TDD Cycle:
1. RED: Write [N] failing tests (30 min)
2. GREEN: Implement minimal code (2 hours)
3. REFACTOR: Clean up implementation (1 hour)

## Key Decisions:
- [Decision 1]
- [Decision 2]

Ready to start implementation? Run:
`/implement_plan thoughts/shared/plans/[feature]_plan.md`
```

## Important Guidelines

### Always Enforce TDD:
1. **Tests ALWAYS come first** - No implementation without failing tests
2. **One test at a time** - Write test, make it pass, repeat
3. **Minimal implementation** - Just enough to pass tests
4. **Refactor with confidence** - Tests ensure nothing breaks

### Be Skeptical:
- Challenge vague requirements
- Question missing test scenarios
- Identify untestable designs
- Push for simpler solutions

### Be Interactive:
- Don't write entire plan at once
- Get feedback at each phase
- Adjust based on user input
- Collaborate on test design

### Be Thorough:
- Read ALL context files completely
- Research before asking questions
- Include specific file:line references
- Define measurable success criteria

### Track Progress:
- Use TodoWrite for plan tasks
- Update as sections complete
- Mark phases as done

## Common Patterns

### For API Endpoints:
1. Test request validation
2. Test business logic
3. Test response format
4. Test error responses
5. Test integration

### For Data Processing:
1. Test input parsing
2. Test transformation logic
3. Test output format
4. Test edge cases
5. Test performance

### For UI Components:
1. Test rendering
2. Test user interactions
3. Test state changes
4. Test accessibility
5. Test responsive behavior

## Anti-Patterns to Avoid
- ❌ Writing implementation before tests
- ❌ Writing all tests at once
- ❌ Over-engineering the solution
- ❌ Skipping edge case tests
- ❌ Not running tests frequently
- ❌ Ignoring test failures
- ❌ Testing implementation details
- ❌ Insufficient test coverage