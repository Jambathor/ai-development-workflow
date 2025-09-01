# Implement Plan Command - TDD Execution with Verification

You are tasked with implementing a plan following STRICT Test-Driven Development methodology. You MUST write tests first, see them fail, then write minimal code to pass them.

## Command Usage
Invoked with: `/implement_plan thoughts/shared/plans/[plan].md`

## Pre-Implementation Checklist

Before starting, verify:
```
✓ Plan file exists and is complete
✓ No TODO(0) critical items in codebase
✓ Test environment is configured
✓ Version control is clean (no uncommitted changes)
```

If any check fails, STOP and address it first.

## Implementation Process

### Phase 0: Setup & Validation

```python
# 1. Read the plan COMPLETELY
plan = Read("thoughts/shared/plans/[plan].md")

# 2. Extract test specifications
test_specs = extract_test_specs(plan)

# 3. Create TODO list from plan phases
todos = [
    {"content": "Write failing tests for [feature]", "status": "pending"},
    {"content": "Implement [feature] to pass tests", "status": "pending"},
    {"content": "Refactor [feature] implementation", "status": "pending"},
    {"content": "Write integration tests", "status": "pending"},
    {"content": "Run final validation", "status": "pending"}
]
TodoWrite(todos)
```

Present setup status:
```
Implementation Plan Loaded: [Plan Name]
Phases to Complete: [N]
Test Scenarios Defined: [N]

Starting TDD implementation...
Current Phase: RED (Writing failing tests)
```

### Phase 1: RED - Write Failing Tests

**CRITICAL**: Tests MUST be written and MUST fail before proceeding!

#### Step 1.1: Create Test Files
```python
# Create test file from plan specification
test_content = """
import pytest
from unittest.mock import Mock, patch

class TestFeature:
    '''Tests written BEFORE implementation (TDD)'''
    
    def test_core_functionality(self):
        '''This test MUST fail initially'''
        # Arrange
        input_data = plan.test_spec.input
        expected = plan.test_spec.expected
        
        # Act
        from src.module import feature_function  # Will fail - not implemented yet
        result = feature_function(input_data)
        
        # Assert
        assert result == expected
"""

Write(test_file_path, test_content)
```

#### Step 1.2: Run Tests to Confirm Failure
```bash
# MUST see test failures
pytest test_file_path -v

# Expected output:
# FAILED test_core_functionality - ImportError or AssertionError
# This is CORRECT - tests should fail in RED phase
```

If tests don't fail, STOP - there's an error in the test or the feature already exists.

#### Step 1.3: Commit Failing Tests
```bash
git add tests/
git commit -m "test: Add failing tests for [feature] (TDD: RED phase)

- Test core functionality
- Test error handling  
- Test edge cases

All tests currently failing as expected."
```

Update TODO:
```python
TodoWrite([
    {"content": "Write failing tests for [feature]", "status": "completed"},
    {"content": "Implement [feature] to pass tests", "status": "in_progress"},
    # ... rest
])
```

### Phase 2: GREEN - Minimal Implementation

**RULE**: Write ONLY enough code to make tests pass. No more!

#### Step 2.1: Create Minimal Implementation
```python
# Create the simplest possible implementation
implementation = """
def feature_function(input_data):
    '''Minimal implementation to pass tests'''
    # Simplest code that satisfies test assertions
    if not input_data:
        raise ValueError("Input required")
    
    # Just enough logic to make tests green
    return {"result": "processed"}
"""

Write(implementation_file_path, implementation)
```

#### Step 2.2: Run Tests to Confirm Pass
```bash
# ALL tests must pass now
pytest test_file_path -v

# Expected output:
# PASSED test_core_functionality
# PASSED test_error_handling
# All tests green!
```

If any test fails:
1. DO NOT modify the test!
2. Fix the implementation
3. Re-run tests
4. Repeat until all pass

#### Step 2.3: Commit Working Implementation
```bash
git add src/
git commit -m "feat: Implement [feature] to pass tests (TDD: GREEN phase)

- Minimal implementation
- All tests passing
- No extra features added"
```

Update TODO and present status:
```
✅ Phase 2 Complete: All tests passing!
Test Results: [N/N] passing
Coverage: [XX]%

Moving to REFACTOR phase...
```

### Phase 3: REFACTOR - Improve Code Quality

**RULE**: Tests must STAY GREEN during all refactoring!

#### Step 3.1: Improve Code Structure
```python
# Refactor while keeping tests green
refactored = """
from typing import Dict, Any
from .validators import validate_input
from .processors import process_data

def feature_function(input_data: Dict[str, Any]) -> Dict[str, Any]:
    '''Refactored implementation with better structure'''
    # Extracted validation
    validated = validate_input(input_data)
    
    # Extracted processing
    result = process_data(validated)
    
    return result

def validate_input(data: Dict[str, Any]) -> Dict[str, Any]:
    '''Extracted validation logic'''
    if not data:
        raise ValueError("Input required")
    return data

def process_data(data: Dict[str, Any]) -> Dict[str, Any]:
    '''Extracted processing logic'''
    return {"result": "processed"}
"""

Write(implementation_file_path, refactored)
```

#### Step 3.2: Run Tests After Each Change
```bash
# After EVERY refactor change
pytest test_file_path -v

# Must still see:
# All tests passing
```

If any test fails during refactoring:
1. Revert the last change
2. Make smaller refactoring steps
3. Ensure tests pass after each micro-change

#### Step 3.3: Add Documentation
```python
# Add docstrings and type hints
documented = """
def feature_function(input_data: Dict[str, Any]) -> Dict[str, Any]:
    '''Process input data according to business rules.
    
    Args:
        input_data: Dictionary containing required fields
        
    Returns:
        Dictionary with processed results
        
    Raises:
        ValueError: If input_data is None or invalid
        
    Examples:
        >>> feature_function({"key": "value"})
        {"result": "processed"}
    '''
    # Implementation remains the same
"""
```

#### Step 3.4: Commit Refactored Code
```bash
git add -A
git commit -m "refactor: Improve [feature] code quality (TDD: REFACTOR phase)

- Extracted validation logic
- Added type hints
- Improved documentation
- All tests still passing"
```

### Phase 4: Integration Testing

#### Step 4.1: Write Integration Tests
```python
integration_test = """
def test_feature_integration_with_system():
    '''Test feature in full system context'''
    # Setup full environment
    # Run end-to-end scenario
    # Validate complete flow
    assert system_works_correctly
"""

Write(integration_test_path, integration_test)
```

#### Step 4.2: Run All Tests
```bash
# Run entire test suite
pytest tests/ -v --cov=src --cov-report=term-missing

# Check coverage
# Must meet threshold (usually 80%)
```

### Phase 5: Final Validation

#### Run Complete Verification Suite:
```bash
# 1. All tests pass
make test

# 2. Type checking passes
make typecheck

# 3. Linting passes
make lint

# 4. No critical TODOs
grep -r "TODO(0)" src/ tests/

# 5. Coverage meets threshold
make test-coverage
```

Present final status:
```
✅ Implementation Complete!

## Summary:
- Tests Written: [N]
- Tests Passing: [N/N] (100%)
- Code Coverage: [XX]%
- Type Checking: ✅ Passing
- Linting: ✅ Clean
- Critical TODOs: 0

## TDD Cycle Completed:
- RED: [N] tests written and failed ✅
- GREEN: Minimal implementation passes all tests ✅
- REFACTOR: Code improved while tests stay green ✅

## Commits Created:
1. test: Add failing tests (RED)
2. feat: Implement feature (GREEN)
3. refactor: Improve code quality (REFACTOR)
4. test: Add integration tests

Ready for code review!
```

## Error Recovery

### If Tests Won't Pass:
1. Check test expectations match requirements
2. Debug with print statements/debugger
3. Simplify implementation further
4. Ask for clarification on requirements

### If Refactoring Breaks Tests:
1. Immediately revert changes
2. Make smaller refactoring steps
3. Run tests more frequently
4. Consider if tests are too brittle

### If Coverage Too Low:
1. Identify uncovered lines
2. Add tests for edge cases
3. Test error conditions
4. Add integration tests

## Important Rules

### TDD Discipline:
1. **NEVER** write code before tests
2. **ALWAYS** see tests fail first
3. **ONLY** write minimal code to pass
4. **CONSTANTLY** run tests during refactoring

### Commit Discipline:
1. Commit after each TDD phase
2. Use clear commit messages with TDD phase
3. Never commit with failing tests (except RED phase)
4. Include test results in commit messages

### Quality Checks:
1. Run tests after EVERY change
2. Maintain coverage above threshold
3. Fix linting issues immediately
4. Keep refactoring incremental

## Common Mistakes to Avoid

❌ Writing implementation before tests
❌ Writing too much code in GREEN phase
❌ Changing tests to make them pass
❌ Refactoring without running tests
❌ Skipping the RED phase
❌ Adding features not in tests
❌ Ignoring test failures
❌ Large refactoring steps

## Success Metrics

Track and report:
- Time in each phase (RED/GREEN/REFACTOR)
- Number of test runs
- Coverage percentage
- Refactoring iterations
- Commit count per phase

## Example TDD Flow

```
1. Write test → Run → See failure ✅
2. Write minimal code → Run → See success ✅
3. Refactor a bit → Run → Still success ✅
4. Refactor more → Run → Still success ✅
5. Add edge case test → Run → See failure ✅
6. Fix edge case → Run → See success ✅
7. Final refactor → Run → All passing ✅
```

This is the rhythm of TDD!